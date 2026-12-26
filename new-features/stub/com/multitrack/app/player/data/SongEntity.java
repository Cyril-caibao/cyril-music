package com.multitrack.app.player.data;

/** 编译期桩：只用于 javac 解析签名，运行时用 APK 里的真实类。 */
public final class SongEntity {
    public SongEntity(long id, String uri, String path, long folderId, String title, String artist,
                      String album, String albumArtist, String composer, String genre,
                      int year, int track, int disc, long durationMs, long sizeBytes, long mtime,
                      String artworkPath, boolean hasEmbeddedLyrics, int playCount, int skipCount,
                      long lastPlayedAt, long dateAdded) {
    }

    public long getId() { return 0; }
    public String getUri() { return null; }
    public String getPath() { return null; }
    public long getFolderId() { return 0; }
    public String getTitle() { return null; }
    public String getArtist() { return null; }
    public String getAlbum() { return null; }
    public String getAlbumArtist() { return null; }
    public String getComposer() { return null; }
    public String getGenre() { return null; }
    public int getYear() { return 0; }
    public int getTrack() { return 0; }
    public int getDisc() { return 0; }
    public long getDurationMs() { return 0; }
    public long getSizeBytes() { return 0; }
    public long getMtime() { return 0; }
    public String getArtworkPath() { return null; }
    public boolean getHasEmbeddedLyrics() { return false; }
    public int getPlayCount() { return 0; }
    public int getSkipCount() { return 0; }
    public long getLastPlayedAt() { return 0; }
    public long getDateAdded() { return 0; }
}
