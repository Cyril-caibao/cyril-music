package com.cyril.app;

import android.util.Base64;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * 本地 127.0.0.1 流式 HTTP 服务：ExoPlayer 通过 Range 请求边解码边播放的 WAV。
 * 解码器/SDP 输出写多少，这里就能送多少；seek 到未解码位置会阻塞等待解码追上。
 */
final class CyrStreamServer {
    private static volatile ServerSocket server;
    private static volatile int port = 0;
    private static final AtomicBoolean started = new AtomicBoolean(false);
    private static final CountDownLatch READY = new CountDownLatch(1);

    private CyrStreamServer() {
    }

    static String urlFor(String path, long mtime, long size, String title) {
        ensureStarted();
        int p = port;
        if (p <= 0) return null;
        String p64 = Base64.encodeToString(path.getBytes(StandardCharsets.UTF_8),
                Base64.URL_SAFE | Base64.NO_WRAP | Base64.NO_PADDING);
        String t64 = Base64.encodeToString((title == null ? "" : title).getBytes(StandardCharsets.UTF_8),
                Base64.URL_SAFE | Base64.NO_WRAP | Base64.NO_PADDING);
        return "http://127.0.0.1:" + p + "/cyl?p=" + p64 + "&m=" + mtime + "&s=" + size + "&t=" + t64;
    }

    private static void ensureStarted() {
        if (started.compareAndSet(false, true)) {
            Thread t = new Thread(CyrStreamServer::acceptLoop, "cyl-http");
            t.setDaemon(true);
            t.start();
        }
        try {
            READY.await(1500L, TimeUnit.MILLISECONDS);
        } catch (InterruptedException ignored) {
        }
    }

    private static void acceptLoop() {
        try {
            ServerSocket ss = new ServerSocket();
            ss.setReuseAddress(true);
            ss.bind(new InetSocketAddress(InetAddress.getByName("127.0.0.1"), 0), 64);
            server = ss;
            port = ss.getLocalPort();
            READY.countDown();
            while (!ss.isClosed()) {
                final Socket s = ss.accept();
                try {
                    s.setTcpNoDelay(true);
                } catch (Throwable ignored) {
                }
                Thread h = new Thread(() -> handle(s), "cyl-http-conn");
                h.setDaemon(true);
                h.start();
            }
        } catch (Throwable t) {
            READY.countDown();
        }
    }

    private static void handle(Socket sock) {
        try (Socket s = sock) {
            s.setSoTimeout(30000);
            InputStream in = new BufferedInputStream(s.getInputStream());
            String req = readLine(in);
            if (req == null) return;
            String rangeHeader = null;
            String line;
            while ((line = readLine(in)) != null && line.length() > 0) {
                if (line.toLowerCase(Locale.US).startsWith("range:")) {
                    rangeHeader = line.substring(6).trim();
                }
            }
            String[] parts = req.split(" ");
            if (parts.length < 2) return;
            String method = parts[0];
            String target = parts[1];
            int q = target.indexOf('?');
            String pathPart = q < 0 ? target : target.substring(0, q);
            OutputStream out = new BufferedOutputStream(s.getOutputStream(), 65536);
            if (!"/cyl".equals(pathPart)) {
                sendSimple(out, 404, "Not Found");
                return;
            }
            Map<String, String> params = parseQuery(q < 0 ? "" : target.substring(q + 1));
            String p64 = params.get("p");
            if (p64 == null) {
                sendSimple(out, 400, "Bad Request");
                return;
            }
            String path;
            String title = "";
            try {
                path = new String(Base64.decode(p64, Base64.URL_SAFE | Base64.NO_WRAP | Base64.NO_PADDING),
                        StandardCharsets.UTF_8);
                String t64 = params.get("t");
                if (t64 != null && t64.length() > 0) {
                    title = new String(Base64.decode(t64, Base64.URL_SAFE | Base64.NO_WRAP | Base64.NO_PADDING),
                            StandardCharsets.UTF_8);
                }
            } catch (Throwable t) {
                sendSimple(out, 400, "Bad Request");
                return;
            }
            long mtime = parseLong(params.get("m"));
            long size = parseLong(params.get("s"));
            File cache = CyrPlay.cacheFile(path, mtime, size);
            if (cache == null) {
                sendSimple(out, 404, "Not Found");
                return;
            }
            // 已经完整缓存：直接读缓存文件
            if (cache.exists() && cache.length() > 0) {
                try (RandomAccessFile raf = new RandomAccessFile(cache, "r")) {
                    serve(out, method, raf, cache.length(), rangeHeader, null);
                }
                out.flush();
                return;
            }
            CyrPlay.DecodeJob job = CyrPlay.getOrStartCylJob(path, cache, title);
            if (job == null) {
                sendSimple(out, 500, "No Job");
                return;
            }
            File sf = job.awaitServeFile(15000L);
            if (sf == null) {
                sendSimple(out, 500, "Decode Failed");
                return;
            }
            long total = job.totalBytes;
            if (total <= 0) total = sf.length();
            RandomAccessFile raf = null;
            try {
                try {
                    raf = new RandomAccessFile(sf.exists() ? sf : cache, "r");
                } catch (FileNotFoundException e) {
                    raf = new RandomAccessFile(cache, "r");
                }
                serve(out, method, raf, total, rangeHeader, job);
            } finally {
                if (raf != null) try { raf.close(); } catch (Throwable ignored) {
                }
            }
            out.flush();
        } catch (Throwable ignored) {
        }
    }

    private static void serve(OutputStream out, String method, RandomAccessFile raf, long total,
                              String rangeHeader, CyrPlay.DecodeJob job) throws IOException {
        long start = 0, end = total - 1;
        boolean partial = false;
        if (rangeHeader != null && rangeHeader.length() > 0 && total > 0) {
            long[] r = parseRange(rangeHeader, total);
            if (r != null) {
                start = r[0];
                end = r[1];
                partial = true;
            }
        }
        if (total <= 0 || end < start) {
            sendSimple(out, 416, "Range Not Satisfiable");
            return;
        }
        long len = end - start + 1;
        StringBuilder hdr = new StringBuilder();
        hdr.append(partial ? "HTTP/1.1 206 Partial Content\r\n" : "HTTP/1.1 200 OK\r\n");
        hdr.append("Content-Type: audio/wav\r\n");
        hdr.append("Accept-Ranges: bytes\r\n");
        hdr.append("Content-Length: ").append(len).append("\r\n");
        if (partial) {
            hdr.append("Content-Range: bytes ").append(start).append("-").append(end)
                    .append("/").append(total).append("\r\n");
        }
        hdr.append("Connection: close\r\n\r\n");
        out.write(hdr.toString().getBytes(StandardCharsets.US_ASCII));
        out.flush();
        if ("HEAD".equalsIgnoreCase(method)) return;

        long pos = start;
        long remaining = len;
        byte[] buf = new byte[65536];
        while (remaining > 0) {
            long avail;
            try {
                avail = raf.length();
            } catch (IOException e) {
                break;
            }
            if (pos < avail) {
                int want = (int) Math.min(remaining, Math.min(avail - pos, (long) buf.length));
                if (want <= 0) continue;
                try {
                    raf.seek(pos);
                    int rd = raf.read(buf, 0, want);
                    if (rd <= 0) {
                        Thread.sleep(2L);
                        continue;
                    }
                    out.write(buf, 0, rd);
                    out.flush();
                    pos += rd;
                    remaining -= rd;
                    continue;
                } catch (InterruptedException e) {
                    return;
                }
            }
            if (job != null) {
                if (job.state == CyrPlay.DecodeJob.FAIL) break;
                if (job.state == CyrPlay.DecodeJob.DONE) {
                    // 解码已完成（文件可能已改名为 cache）；再确认一次长度
                    if (pos >= total) break;
                    if (pos >= raf.length()) break;
                    continue;
                }
            } else {
                break;
            }
            try {
                Thread.sleep(4L);
            } catch (InterruptedException e) {
                return;
            }
        }
    }

    private static long[] parseRange(String h, long total) {
        try {
            String v = h;
            int i = v.toLowerCase(Locale.US).indexOf("bytes=");
            if (i < 0) return null;
            v = v.substring(i + 6).trim();
            int comma = v.indexOf(',');
            if (comma >= 0) v = v.substring(0, comma).trim();
            int dash = v.indexOf('-');
            if (dash < 0) return null;
            String a = v.substring(0, dash).trim();
            String b = v.substring(dash + 1).trim();
            long start, end;
            if (a.length() == 0) {
                long suffix = Long.parseLong(b);
                if (suffix <= 0) return null;
                start = Math.max(0L, total - suffix);
                end = total - 1;
            } else {
                start = Long.parseLong(a);
                end = b.length() == 0 ? total - 1 : Math.min(Long.parseLong(b), total - 1);
            }
            if (start < 0 || start >= total || end < start) return null;
            return new long[]{start, end};
        } catch (Throwable t) {
            return null;
        }
    }

    private static void sendSimple(OutputStream out, int code, String text) {
        try {
            byte[] body = text.getBytes(StandardCharsets.UTF_8);
            String hdr = "HTTP/1.1 " + code + " " + text + "\r\n"
                    + "Content-Type: text/plain\r\n"
                    + "Content-Length: " + body.length + "\r\n"
                    + "Connection: close\r\n\r\n";
            out.write(hdr.getBytes(StandardCharsets.US_ASCII));
            out.write(body);
            out.flush();
        } catch (Throwable ignored) {
        }
    }

    private static String readLine(InputStream in) throws IOException {
        StringBuilder sb = new StringBuilder();
        while (true) {
            int c = in.read();
            if (c < 0) return sb.length() == 0 ? null : sb.toString();
            if (c == '\n') break;
            if (c != '\r') sb.append((char) c);
            if (sb.length() > 8192) break;
        }
        return sb.toString();
    }

    private static Map<String, String> parseQuery(String q) {
        Map<String, String> m = new HashMap<>();
        if (q == null || q.length() == 0) return m;
        for (String kv : q.split("&")) {
            int e = kv.indexOf('=');
            if (e <= 0) continue;
            m.put(kv.substring(0, e), kv.substring(e + 1));
        }
        return m;
    }

    private static long parseLong(String s) {
        try {
            return Long.parseLong(s);
        } catch (Throwable t) {
            return 0L;
        }
    }
}
