package com.multitrack.app.player.playback

import android.content.Context
import android.content.SharedPreferences
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.media3.common.C
import androidx.media3.common.audio.AudioProcessor
import androidx.media3.common.audio.BaseAudioProcessor
import com.multitrack.app.audio.BiquadCalc
import com.multitrack.app.audio.Coefficients
import com.multitrack.app.audio.EqBand
import com.multitrack.app.audio.EqType
import java.nio.ByteBuffer
import java.nio.ByteOrder
import kotlin.math.PI
import kotlin.math.abs
import kotlin.math.cos
import kotlin.math.exp
import kotlin.math.log10
import kotlin.math.max
import kotlin.math.min
import kotlin.math.pow
import kotlin.math.sin
import kotlin.math.sqrt
import kotlin.math.tanh
import org.json.JSONArray
import org.json.JSONObject

/**
 * Cyril 3D / 动态 EQ 软件 DSP。
 *
 * 为什么不用系统 audiofx：
 * - Virtualizer / Equalizer 只能给出「宽度」和静态增益，做不了真正的方位、距离、早期反射，
 *   也没法按电平实时改变某个频段的增益（动态 EQ）。
 * - 这里把处理挂进 Media3 的 AudioProcessor 链，解码后的 PCM 先过这一层，再交给 AudioTrack；
 *   系统 EQ / 低频 / 混响仍然挂在 audioSessionId 上，两套是叠加关系。
 *
 * 所有参数都是纯本地、无网络、无 GMS。
 */
object CyrilDsp {

    /** 10 段动态 EQ 的中心频率，和播放器界面的 10 根滑杆一致。 */
    val CENTERS = floatArrayOf(31f, 62f, 125f, 250f, 500f, 1000f, 2000f, 4000f, 8000f, 16000f)
    val CENTER_LABELS = arrayOf("31", "62", "125", "250", "500", "1k", "2k", "4k", "8k", "16k")

    data class DynBand(
        val on: Boolean = false,
        val thresholdDb: Float = -30f,
        val ratio: Float = 4f,
        val attackMs: Float = 10f,
        val releaseMs: Float = 180f,
        val rangeDb: Float = -6f
    )

    data class Spatial(
        val on: Boolean = false,
        val azimuth: Float = 0f,       // -180…180 度，0 = 正前方
        val elevation: Float = 0f,     // -90…90 度
        val distance: Float = 0.22f,   // 0…1
        val room: Float = 0.32f,       // 0…1 早期反射/空间感
        val width: Float = 0.55f,      // 0…1 立体声宽度
        val orbit: Float = 0f          // 0…1 自动环绕速度，0 = 关
    )

    data class Config(
        val dynOn: Boolean = false,
        val bands: List<DynBand> = List(10) { DynBand() },
        val spatial: Spatial = Spatial()
    )

    /** UI 读这个（Compose 状态）；音频线程读 [audioConfig]（普通 volatile，避免每样本读快照）。 */
    var config by mutableStateOf(Config())
        private set

    @Volatile
    private var audioConfig: Config = config

    private var prefs: SharedPreferences? = null
    private var loading = false
    private var lastSaveAt = 0L

    /** App 启动时调用一次：把上次的动态 EQ / 3D 空间参数读回来。 */
    fun attach(context: Context) {
        if (prefs != null) return
        prefs = context.applicationContext.getSharedPreferences("cyril_ui", Context.MODE_PRIVATE)
        load()
    }

    private fun load() {
        val raw = prefs?.getString(KEY_DSP, null) ?: return
        runCatching {
            val o = JSONObject(raw)
            val arr = o.optJSONArray("bands")
            val bands = List(10) { i ->
                val b = arr?.optJSONObject(i)
                DynBand(
                    on = b?.optBoolean("on", false) ?: false,
                    thresholdDb = b?.optDouble("thresholdDb", -30.0)?.toFloat() ?: -30f,
                    ratio = b?.optDouble("ratio", 4.0)?.toFloat() ?: 4f,
                    attackMs = b?.optDouble("attackMs", 10.0)?.toFloat() ?: 10f,
                    releaseMs = b?.optDouble("releaseMs", 180.0)?.toFloat() ?: 180f,
                    rangeDb = b?.optDouble("rangeDb", -6.0)?.toFloat() ?: -6f
                )
            }
            val sp = o.optJSONObject("spatial")
            val spatial = Spatial(
                on = sp?.optBoolean("on", false) ?: false,
                azimuth = sp?.optDouble("azimuth", 0.0)?.toFloat() ?: 0f,
                elevation = sp?.optDouble("elevation", 0.0)?.toFloat() ?: 0f,
                distance = sp?.optDouble("distance", 0.22)?.toFloat() ?: 0.22f,
                room = sp?.optDouble("room", 0.32)?.toFloat() ?: 0.32f,
                width = sp?.optDouble("width", 0.55)?.toFloat() ?: 0.55f,
                orbit = sp?.optDouble("orbit", 0.0)?.toFloat() ?: 0f
            )
            loading = true
            commit(Config(dynOn = o.optBoolean("dynOn", false), bands = bands, spatial = spatial))
            loading = false
        }
    }

    private fun save(next: Config) {
        if (loading) return
        val now = System.currentTimeMillis()
        if (now - lastSaveAt < 400L) return
        lastSaveAt = now
        val p = prefs ?: return
        runCatching {
            val o = JSONObject().put("dynOn", next.dynOn)
            val arr = JSONArray()
            for (b in next.bands) {
                arr.put(JSONObject().apply {
                    put("on", b.on)
                    put("thresholdDb", b.thresholdDb.toDouble())
                    put("ratio", b.ratio.toDouble())
                    put("attackMs", b.attackMs.toDouble())
                    put("releaseMs", b.releaseMs.toDouble())
                    put("rangeDb", b.rangeDb.toDouble())
                })
            }
            o.put("bands", arr)
            o.put("spatial", JSONObject().apply {
                put("on", next.spatial.on)
                put("azimuth", next.spatial.azimuth.toDouble())
                put("elevation", next.spatial.elevation.toDouble())
                put("distance", next.spatial.distance.toDouble())
                put("room", next.spatial.room.toDouble())
                put("width", next.spatial.width.toDouble())
                put("orbit", next.spatial.orbit.toDouble())
            })
            p.edit().putString(KEY_DSP, o.toString()).apply()
        }
    }

    private fun commit(next: Config) {
        config = next
        audioConfig = next
        save(next)
    }

    fun setDynOn(on: Boolean) = commit(config.copy(dynOn = on))

    fun updateBand(index: Int, block: (DynBand) -> DynBand) {
        if (index !in 0 until 10) return
        val list = config.bands.toMutableList()
        list[index] = block(list[index])
        commit(config.copy(bands = list))
    }

    fun setBandOn(index: Int, on: Boolean) = updateBand(index) { it.copy(on = on) }

    fun updateSpatial(block: (Spatial) -> Spatial) = commit(config.copy(spatial = block(config.spatial)))

    fun setSpatialOn(on: Boolean) = updateSpatial { it.copy(on = on) }

    fun resetAll() {
        commit(Config())
    }

    private const val KEY_DSP = "cyril_dsp_config"

    // ================= 音频线程使用的状态 =================

    private var sampleRate = 44100
    private var channels = 2

    private val bands = Array(10) { BandRuntime() }
    private val space = SpatialRuntime()

    private var left = FloatArray(0)
    private var right = FloatArray(0)

    fun configure(sampleRate: Int, channels: Int) {
        this.sampleRate = sampleRate.coerceAtLeast(8000)
        this.channels = channels.coerceIn(1, 2)
        reset()
    }

    fun reset() {
        bands.forEach { it.reset() }
        space.reset(sampleRate)
        ringPos = 0
        ringFilled = 0
        spectrumCounter = 0
        spectrum = FloatArray(SPECTRUM_BINS)
        level = 0f
    }

    /** Media3 传进来的是交错 16bit PCM；原地改成处理后的样本。 */
    fun process(buffer: ShortArray, sampleCount: Int) {
        val frames = sampleCount / channels
        if (frames <= 0) return
        if (left.size < frames) {
            left = FloatArray(frames)
            right = FloatArray(frames)
        }
        if (channels == 1) {
            for (i in 0 until frames) {
                val v = buffer[i] / 32768f
                left[i] = v
                right[i] = v
            }
        } else {
            var p = 0
            for (i in 0 until frames) {
                left[i] = buffer[p] / 32768f
                right[i] = buffer[p + 1] / 32768f
                p += 2
            }
        }

        val cfg = audioConfig
        if (cfg.dynOn) {
            for (i in 0 until 10) {
                val b = cfg.bands[i]
                if (b.on) bands[i].process(left, right, frames, i, b, sampleRate)
                else bands[i].clearGain()
            }
        } else {
            bands.forEach { it.clearGain() }
        }
        if (cfg.spatial.on) space.process(left, right, frames, cfg.spatial, sampleRate)

        // 只有开启动态 EQ / 3D 时才做软限幅；默认路径原样通过，不改变音色
        if (cfg.dynOn || cfg.spatial.on) {
            for (i in 0 until frames) {
                left[i] = softClip(left[i])
                right[i] = softClip(right[i])
            }
        } else {
            for (i in 0 until frames) {
                left[i] = left[i].coerceIn(-1f, 1f)
                right[i] = right[i].coerceIn(-1f, 1f)
            }
        }

        pushSpectrum(frames)

        if (channels == 1) {
            for (i in 0 until frames) buffer[i] = (left[i] * 32767f).toInt().coerceIn(-32768, 32767).toShort()
        } else {
            var p = 0
            for (i in 0 until frames) {
                buffer[p] = (left[i] * 32767f).toInt().coerceIn(-32768, 32767).toShort()
                buffer[p + 1] = (right[i] * 32767f).toInt().coerceIn(-32768, 32767).toShort()
                p += 2
            }
        }
    }

    /** 0.95 以下完全透明，以上平滑压到 1.0，避免硬削波的咔哒声。 */
    private fun softClip(v: Float): Float {
        val t = 0.985f
        return when {
            v > t -> t + (1f - t) * tanh((v - t) / (1f - t))
            v < -t -> -t - (1f - t) * tanh((-v - t) / (1f - t))
            else -> v
        }
    }

    // ================= 动态 EQ =================

    private class BiquadState {
        private var x1 = 0.0
        private var x2 = 0.0
        private var y1 = 0.0
        private var y2 = 0.0

        fun reset() {
            x1 = 0.0; x2 = 0.0; y1 = 0.0; y2 = 0.0
        }

        fun process(c: Coefficients, input: Double): Double {
            val out = c.b0 * input + c.b1 * x1 + c.b2 * x2 - c.a1 * y1 - c.a2 * y2
            x2 = x1; x1 = input
            y2 = y1; y1 = out
            return out
        }
    }

    private class BandRuntime {
        private val detL = BiquadState()
        private val detR = BiquadState()
        private val filtL = BiquadState()
        private val filtR = BiquadState()

        private var detCoeff: Coefficients? = null
        private var detKey = -1
        private var filtCoeff: Coefficients? = null
        private var filtGain = 999f
        private var env = 0f
        private var gainDb = 0f
        private var counter = 0

        fun reset() {
            detL.reset(); detR.reset(); filtL.reset(); filtR.reset()
            detCoeff = null; detKey = -1; filtCoeff = null; filtGain = 999f
            env = 0f; gainDb = 0f; counter = 0
        }

        fun clearGain() {
            gainDb = 0f
            if (abs(filtGain) > 0.01f) {
                filtGain = 0f
                filtCoeff = null
                // 关掉这一段时清滤波器状态，重新打开不会把旧样本的尾巴带进来
                filtL.reset()
                filtR.reset()
            }
        }

        fun process(left: FloatArray, right: FloatArray, count: Int, index: Int, cfg: DynBand, sr: Int) {
            val detKeyNow = sr xor (index shl 16)
            if (detCoeff == null || detKey != detKeyNow) {
                // 探测器：+12dB 的峰值滤波器，用来「听」这个频段有多响
                detCoeff = BiquadCalc.compute(
                    EqBand(1, EqType.BELL, CyrilDsp.CENTERS[index], 12f, 1.2f), sr
                )
                detKey = detKeyNow
            }
            val dc = detCoeff ?: return
            val atk = exp(-1.0 / (sr * max(0.2f, cfg.attackMs) / 1000.0)).toFloat()
            val rel = exp(-1.0 / (sr * max(5f, cfg.releaseMs) / 1000.0)).toFloat()
            val ratio = cfg.ratio.coerceIn(1f, 20f)
            val range = cfg.rangeDb.coerceIn(-18f, 18f)
            val thr = cfg.thresholdDb.coerceIn(-72f, 0f)

            for (i in 0 until count) {
                val mono = ((left[i] + right[i]) * 0.5f).toDouble()
                val d = abs(detL.process(dc, mono)).toFloat()
                env = if (d > env) atk * env + (1f - atk) * d else rel * env + (1f - rel) * d

                counter++
                if (counter >= 24) {
                    counter = 0
                    val envDb = 20f * log10(env + 1e-9f)
                    var target = 0f
                    val over = envDb - thr
                    if (over > 0f) {
                        target = if (range >= 0f) {
                            min(range, over * (ratio - 1f) * 0.55f)
                        } else {
                            -min(-range, over * (1f - 1f / ratio))
                        }
                    }
                    val gCoef = if (target < gainDb) atk else rel
                    gainDb = gCoef * gainDb + (1f - gCoef) * target
                    if (abs(gainDb - filtGain) > 0.03f) {
                        filtGain = gainDb
                        filtCoeff = BiquadCalc.compute(
                            EqBand(1, EqType.BELL, CyrilDsp.CENTERS[index], filtGain, 1.0f), sr
                        )
                    }
                }
                val fc = filtCoeff ?: continue
                left[i] = filtL.process(fc, left[i].toDouble()).toFloat()
                right[i] = filtR.process(fc, right[i].toDouble()).toFloat()
            }
        }
    }

    // ================= 3D 空间 =================

    private class SpatialRuntime {
        private var elevLpL = 0f
        private var elevLpR = 0f
        private var distLpL = 0f
        private var distLpR = 0f
        private var orbitPhase = 0f
        private var itdL = FloatArray(1)
        private var itdR = FloatArray(1)
        private var itdPosL = 0
        private var itdPosR = 0
        private var roomL = FloatArray(1)
        private var roomR = FloatArray(1)
        private var roomPos = 0

        fun reset(sr: Int) {
            elevLpL = 0f; elevLpR = 0f
            distLpL = 0f; distLpR = 0f
            orbitPhase = 0f
            val itdSize = (sr * 0.0012f).toInt().coerceAtLeast(4)
            itdL = FloatArray(itdSize); itdR = FloatArray(itdSize)
            itdPosL = 0; itdPosR = 0
            val roomSize = (sr * 0.045f).toInt().coerceAtLeast(64)
            roomL = FloatArray(roomSize); roomR = FloatArray(roomSize)
            roomPos = 0
        }

        fun process(left: FloatArray, right: FloatArray, count: Int, cfg: Spatial, sr: Int) {
            if (itdL.size < 4) reset(sr)
            val width = 1f + cfg.width.coerceIn(0f, 1f) * 1.7f
            val dist = cfg.distance.coerceIn(0f, 1f)
            val distGain = 1f / (1f + dist * 1.6f)
            val room = cfg.room.coerceIn(0f, 1f)
            val roomDelay = (sr * (0.012f + room * 0.023f)).toInt().coerceIn(1, roomL.size - 1)
            val tiltDb = (cfg.elevation.coerceIn(-90f, 90f) / 90f) * 4.5f
            val tiltGain = 10.0.pow(tiltDb / 20.0).toFloat()
            val distLp = 1f - exp(-2.0 * PI * (18000.0 - dist * 13000.0) / sr).toFloat()
            val elevLp = 1f - exp(-2.0 * PI * 220.0 / sr).toFloat()
            val orbitStep = cfg.orbit.coerceIn(0f, 1f) * 0.22f / sr

            for (i in 0 until count) {
                var l = left[i]
                var r = right[i]

                // 1) M/S 宽度
                val mid = (l + r) * 0.5f
                val side = (l - r) * 0.5f * width
                val xl = mid + side
                val xr = mid - side

                // 2) 方位旋转（等功率矩阵）
                var az = cfg.azimuth.coerceIn(-180f, 180f)
                if (cfg.orbit > 0f) {
                    orbitPhase += orbitStep
                    if (orbitPhase > 2f * PI.toFloat()) orbitPhase -= 2f * PI.toFloat()
                    az += sin(orbitPhase) * 42f
                }
                val a = (az * PI / 180.0).toFloat()
                val c = cos(a)
                val s = sin(a)
                var yl = xl * c + xr * s
                var yr = xr * c - xl * s

                // 3) ITD：给偏侧的那只耳朵加最多 0.6ms 延迟
                itdL[itdPosL] = xl
                itdR[itdPosR] = xr
                val itdSamples = (sin(a) * 0.0006f * sr).toInt().coerceIn(-itdL.size + 1, itdL.size - 1)
                if (itdSamples > 0) {
                    var p = itdPosL - itdSamples
                    if (p < 0) p += itdL.size
                    yl = yl * 0.35f + itdL[p] * 0.65f
                } else if (itdSamples < 0) {
                    var p = itdPosR + itdSamples
                    if (p < 0) p += itdR.size
                    yr = yr * 0.35f + itdR[p] * 0.65f
                }
                itdPosL = (itdPosL + 1) % itdL.size
                itdPosR = (itdPosR + 1) % itdR.size

                // 4) 仰角：高频搁架式倾斜（上=更亮，下=更闷）
                elevLpL += elevLp * (yl - elevLpL)
                elevLpR += elevLp * (yr - elevLpR)
                yl = elevLpL + (yl - elevLpL) * tiltGain
                yr = elevLpR + (yr - elevLpR) * tiltGain

                // 5) 距离：衰减 + 低通
                yl *= distGain
                yr *= distGain
                distLpL += distLp * (yl - distLpL)
                distLpR += distLp * (yr - distLpR)
                yl = distLpL
                yr = distLpR

                // 6) 早期反射：交叉延迟，制造房间边界
                if (room > 0.001f) {
                    var p = roomPos - roomDelay
                    if (p < 0) p += roomL.size
                    val dl = roomL[p]
                    val dr = roomR[p]
                    roomL[roomPos] = yl
                    roomR[roomPos] = yr
                    yl = yl * (1f - room * 0.18f) + dr * room * 0.32f
                    yr = yr * (1f - room * 0.18f) + dl * room * 0.32f
                    roomPos = (roomPos + 1) % roomL.size
                }

                left[i] = yl
                right[i] = yr
            }
        }
    }

    // ================= 频谱（3D 可视化用） =================

    private const val FFT_N = 1024
    private const val SPECTRUM_BINS = 32
    private val ring = FloatArray(FFT_N)
    private var ringPos = 0
    private var ringFilled = 0
    private var spectrumCounter = 0
    private val window = FloatArray(FFT_N) { i ->
        (0.5 - 0.5 * cos(2.0 * PI * i / (FFT_N - 1))).toFloat()
    }
    private val fftRe = FloatArray(FFT_N)
    private val fftIm = FloatArray(FFT_N)

    @Volatile
    var spectrum: FloatArray = FloatArray(SPECTRUM_BINS)
        private set

    @Volatile
    var level: Float = 0f
        private set

    private fun pushSpectrum(frames: Int) {
        var sum = 0f
        for (i in 0 until frames) {
            val m = (left[i] + right[i]) * 0.5f
            ring[ringPos] = m
            ringPos = (ringPos + 1) % FFT_N
            if (ringFilled < FFT_N) ringFilled++
            sum += m * m
        }
        level = level * 0.8f + sqrt(sum / frames) * 0.2f
        spectrumCounter += frames
        if (spectrumCounter >= 512) {
            spectrumCounter = 0
            computeSpectrum()
        }
    }

    private fun computeSpectrum() {
        if (ringFilled < FFT_N / 3) return
        java.util.Arrays.fill(fftIm, 0f)
        for (i in 0 until FFT_N) {
            fftRe[i] = ring[(ringPos + i) % FFT_N] * window[i]
        }
        fft(fftRe, fftIm)
        val prev = spectrum
        val out = FloatArray(SPECTRUM_BINS)
        val logMin = log10(35.0)
        val logMax = log10(16000.0)
        val binHz = sampleRate.toDouble() / FFT_N
        for (b in 0 until SPECTRUM_BINS) {
            val f0 = 10.0.pow(logMin + (logMax - logMin) * (b.toDouble() / SPECTRUM_BINS))
            val f1 = 10.0.pow(logMin + (logMax - logMin) * ((b + 1).toDouble() / SPECTRUM_BINS))
            val lo = (f0 / binHz).toInt().coerceIn(1, FFT_N / 2 - 1)
            val hi = (f1 / binHz).toInt().coerceIn(lo + 1, FFT_N / 2)
            var peak = 1e-9f
            for (k in lo until hi) {
                val mag = sqrt(fftRe[k] * fftRe[k] + fftIm[k] * fftIm[k]) / FFT_N
                if (mag > peak) peak = mag
            }
            val db = 20.0 * log10(peak.toDouble())
            val v = ((db + 72.0) / 72.0).coerceIn(0.0, 1.0).toFloat()
            out[b] = max(v, prev.getOrElse(b) { 0f } * 0.80f)
        }
        spectrum = out
    }

    private fun fft(re: FloatArray, im: FloatArray) {
        val n = re.size
        var j = 0
        for (i in 1 until n) {
            var bit = n shr 1
            while (j and bit != 0) {
                j = j xor bit
                bit = bit shr 1
            }
            j = j or bit
            if (i < j) {
                val tr = re[i]; re[i] = re[j]; re[j] = tr
                val ti = im[i]; im[i] = im[j]; im[j] = ti
            }
        }
        var len = 2
        while (len <= n) {
            val ang = -2.0 * PI / len
            val wr = cos(ang)
            val wi = sin(ang)
            var i = 0
            while (i < n) {
                var cwR = 1.0
                var cwI = 0.0
                for (k in 0 until len / 2) {
                    val ur = re[i + k]
                    val ui = im[i + k]
                    val vr = re[i + k + len / 2] * cwR - im[i + k + len / 2] * cwI
                    val vi = re[i + k + len / 2] * cwI + im[i + k + len / 2] * cwR
                    re[i + k] = (ur + vr).toFloat()
                    im[i + k] = (ui + vi).toFloat()
                    re[i + k + len / 2] = (ur - vr).toFloat()
                    im[i + k + len / 2] = (ui - vi).toFloat()
                    val nwr = cwR * wr - cwI * wi
                    cwI = cwR * wi + cwI * wr
                    cwR = nwr
                }
                i += len
            }
            len = len shl 1
        }
    }
}

/**
 * Media3 音频处理器：把 16bit PCM 交给 [CyrilDsp]。
 * 只有 1/2 声道、PCM16 才接；其它格式直接拒绝，让播放器走原路径。
 */
object CyrilAudioProcessor : BaseAudioProcessor() {

    private var shorts = ShortArray(0)
    /** 非 PCM16 / 多声道时原样透传，绝不因为 DSP 让整首歌播不出来 */
    @Volatile
    private var passthrough = false

    override fun onConfigure(inputAudioFormat: AudioProcessor.AudioFormat): AudioProcessor.AudioFormat {
        if (inputAudioFormat.encoding != C.ENCODING_PCM_16BIT) {
            passthrough = true
            return inputAudioFormat
        }
        if (inputAudioFormat.channelCount != 1 && inputAudioFormat.channelCount != 2) {
            passthrough = true
            return inputAudioFormat
        }
        passthrough = false
        CyrilDsp.configure(inputAudioFormat.sampleRate, inputAudioFormat.channelCount)
        // 单声道保持单声道输出；内部虽然用 L/R 两份数组跑算法，
        // 但最终只回写一路，不能向 AudioSink 虚报成 2 声道。
        return inputAudioFormat
    }

    override fun isActive(): Boolean = true

    override fun queueInput(inputBuffer: ByteBuffer) {
        val remaining = inputBuffer.remaining()
        if (remaining < 2) {
            inputBuffer.position(inputBuffer.limit())
            return
        }
        if (passthrough) {
            val out = replaceOutputBuffer(remaining)
            out.put(inputBuffer)
            out.flip()
            return
        }
        val samples = remaining / 2
        if (shorts.size < samples) shorts = ShortArray(samples)
        val sb = inputBuffer.order(ByteOrder.nativeOrder()).asShortBuffer()
        sb.get(shorts, 0, samples)
        inputBuffer.position(inputBuffer.position() + samples * 2)

        CyrilDsp.process(shorts, samples)

        val out = replaceOutputBuffer(samples * 2)
        out.order(ByteOrder.nativeOrder())
        for (i in 0 until samples) out.putShort(shorts[i])
        out.flip()
    }

    override fun onQueueEndOfStream() {}
    override fun onFlush() {
        CyrilDsp.reset()
    }

    override fun onReset() {
        CyrilDsp.reset()
    }
}
