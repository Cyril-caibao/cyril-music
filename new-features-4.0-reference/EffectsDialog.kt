package com.multitrack.app.player.ui

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.gestures.detectDragGestures
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Slider
import androidx.compose.material3.SliderDefaults
import androidx.compose.material3.Surface
import androidx.compose.material3.Switch
import androidx.compose.material3.SwitchDefaults
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.window.Dialog
import com.multitrack.app.player.playback.AudioFx
import com.multitrack.app.player.playback.CyrilDsp
import com.multitrack.app.player.playback.CyrilDsp.Spatial
import kotlin.math.abs
import kotlin.math.roundToInt

/**
 * 音效面板：
 * - 系统 audiofx：10 段均衡 + 超低重音 + 系统 3D 宽度 + 混响
 * - Cyril 软件 DSP：3D 空间声场（方位/仰角/距离/房间/自动环绕）
 * - Cyril 动态 EQ：10 段，每段阈值/比例/启动/释放/动态范围
 *
 * 两套是叠加的：系统 EQ 负责静态音色，动态 EQ 只处理超过阈值的频段，
 * 3D 空间放在最后。全部本地计算，不联网。
 */
@Composable
fun EffectsDialog(onDismiss: () -> Unit) {
    val cfg = CyrilDsp.config
    var selectedBand by remember { mutableStateOf(0) }
    val band = cfg.bands[selectedBand]

    Dialog(onDismissRequest = onDismiss) {
        Surface(color = PColors.Surface, shape = RoundedCornerShape(14.dp), modifier = Modifier.fillMaxWidth()) {
            Column(modifier = Modifier.padding(18.dp)) {
                Text("音效", color = PColors.Text, fontSize = 18.sp, fontWeight = FontWeight.SemiBold)
                Text(
                    "系统 EQ / 混响 + Cyril 3D 空间 + 10 段动态 EQ（软件 DSP，不联网）",
                    color = PColors.TextWeak, fontSize = 11.sp, modifier = Modifier.padding(top = 2.dp)
                )

                Column(
                    modifier = Modifier.heightIn(max = 500.dp).verticalScroll(rememberScrollState()).padding(top = 8.dp),
                    verticalArrangement = Arrangement.spacedBy(2.dp)
                ) {
                    // ---------- 系统 audiofx ----------
                    Section("均衡器 10 段（系统）" + if (!AudioFx.hasEq) "（本机不支持）" else "")
                    for (i in 0 until 10) {
                        val label = if (AudioFx.hwCenters.isNotEmpty()) {
                            val c = AudioFx.hwCenters[AudioFx.uiToHwIndex(i)]
                            if (c >= 1000) "${c / 1000}.${(c % 1000) / 100}k Hz" else "$c Hz"
                        } else "EQ ${i + 1}"
                        SliderRow(
                            label = label,
                            value = AudioFx.bands[i].toFloat(),
                            range = -1200f..1200f,
                            enabled = AudioFx.hasEq,
                            valueText = "${AudioFx.bands[i] / 100f}"
                        ) { AudioFx.setBand(i, it.toInt()) }
                    }

                    Section("低频 / 系统立体声")
                    SliderRow("超低重音", AudioFx.bassStrength.toFloat(), 0f..1000f, AudioFx.hasBass,
                        "${AudioFx.bassStrength / 10}%") { AudioFx.setBass(it.toInt()) }
                    SliderRow("系统 3D 宽度", AudioFx.spatialWidth.toFloat(), 0f..1000f, AudioFx.hasVirt,
                        "${AudioFx.spatialWidth / 10}%") { AudioFx.setSpatial(it.toInt()) }

                    Section("混响" + if (!AudioFx.hasRev) "（本机不支持）" else "")
                    SliderRow("湿声强度", AudioFx.reverbWetLevel.toFloat(), 0f..1000f, AudioFx.hasRev,
                        "${AudioFx.reverbWetLevel / 10}%") { AudioFx.setReverbWet(it.toInt()) }
                    SliderRow("房间大小", AudioFx.reverbRoomSize.toFloat(), 0f..1000f, AudioFx.hasRev,
                        "${AudioFx.reverbRoomSize / 10}%") { AudioFx.setReverbRoom(it.toInt()) }
                    SliderRow("扩散（房间宽度）", AudioFx.reverbDiffusionValue.toFloat(), 0f..1000f, AudioFx.hasRev,
                        "${AudioFx.reverbDiffusionValue / 10}%") { AudioFx.setReverbDiffusion(it.toInt()) }

                    // ---------- 3D 空间 ----------
                    Section("Cyril 3D 空间声场（软件 DSP）")
                    SwitchRow(
                        "启用 3D 空间",
                        cfg.spatial.on,
                        "耳机效果最佳；外放主要听宽度和早期反射"
                    ) { CyrilDsp.setSpatialOn(it) }
                    if (cfg.spatial.on) {
                        SpatialPad(cfg.spatial) { az, el ->
                            CyrilDsp.updateSpatial { it.copy(azimuth = az, elevation = el) }
                        }
                        SliderRow("距离", cfg.spatial.distance, 0f..1f, true,
                            "${(cfg.spatial.distance * 100).roundToInt()}%") {
                            CyrilDsp.updateSpatial { s -> s.copy(distance = it) }
                        }
                        SliderRow("空间感", cfg.spatial.room, 0f..1f, true,
                            "${(cfg.spatial.room * 100).roundToInt()}%") {
                            CyrilDsp.updateSpatial { s -> s.copy(room = it) }
                        }
                        SliderRow("立体声宽度", cfg.spatial.width, 0f..1f, true,
                            "${(cfg.spatial.width * 100).roundToInt()}%") {
                            CyrilDsp.updateSpatial { s -> s.copy(width = it) }
                        }
                        SliderRow("自动环绕", cfg.spatial.orbit, 0f..1f, true,
                            if (cfg.spatial.orbit <= 0.01f) "关" else "${(cfg.spatial.orbit * 100).roundToInt()}%") {
                            CyrilDsp.updateSpatial { s -> s.copy(orbit = it) }
                        }
                    }

                    // ---------- 动态 EQ ----------
                    Section("动态均衡器 10 段（软件 DSP）")
                    SwitchRow(
                        "启用动态 EQ",
                        cfg.dynOn,
                        "只压/提超过阈值的频段，和上面的系统 EQ 叠加"
                    ) { CyrilDsp.setDynOn(it) }
                    if (cfg.dynOn) {
                        BandSelector(selectedBand) { selectedBand = it }
                        BandMeter(cfg.bands)
                        SwitchRow("本段启用", band.on, null) { CyrilDsp.setBandOn(selectedBand, it) }
                        SliderRow("阈值", band.thresholdDb, -60f..-6f, band.on,
                            "${band.thresholdDb.roundToInt()} dB") {
                            CyrilDsp.updateBand(selectedBand) { b -> b.copy(thresholdDb = it) }
                        }
                        SliderRow("比例", band.ratio, 1f..10f, band.on,
                            "%.1f:1".format(band.ratio)) {
                            CyrilDsp.updateBand(selectedBand) { b -> b.copy(ratio = it) }
                        }
                        SliderRow("启动", band.attackMs, 1f..100f, band.on,
                            "${band.attackMs.roundToInt()} ms") {
                            CyrilDsp.updateBand(selectedBand) { b -> b.copy(attackMs = it) }
                        }
                        SliderRow("释放", band.releaseMs, 30f..800f, band.on,
                            "${band.releaseMs.roundToInt()} ms") {
                            CyrilDsp.updateBand(selectedBand) { b -> b.copy(releaseMs = it) }
                        }
                        SliderRow("动态范围", band.rangeDb, -12f..12f, band.on,
                            "%+.1f dB".format(band.rangeDb)) {
                            CyrilDsp.updateBand(selectedBand) { b -> b.copy(rangeDb = it) }
                        }
                        Text(
                            "负值 = 响度超过阈值时往下压；正值 = 往上提。10 段中心频率 " +
                                "31/62/125/250/500/1k/2k/4k/8k/16k Hz。",
                            color = PColors.TextWeak, fontSize = 9.sp,
                            modifier = Modifier.padding(top = 4.dp)
                        )
                    }
                }

                Row(
                    modifier = Modifier.fillMaxWidth().padding(top = 10.dp),
                    horizontalArrangement = Arrangement.End,
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    TextButton(onClick = {
                        AudioFx.resetAll()
                        CyrilDsp.resetAll()
                    }) { Text("全部复位", color = PColors.TextDim) }
                    TextButton(onClick = onDismiss) { Text("关闭", color = PColors.Accent) }
                }
            }
        }
    }
}

@Composable
private fun Section(title: String) {
    Text(title, color = PColors.TextDim, fontSize = 11.sp, modifier = Modifier.padding(top = 10.dp, bottom = 2.dp))
}

@Composable
private fun SwitchRow(
    label: String,
    checked: Boolean,
    sub: String?,
    onChange: (Boolean) -> Unit
) {
    Row(
        modifier = Modifier.fillMaxWidth().padding(top = 6.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Column(modifier = Modifier.weight(1f)) {
            Text(label, color = PColors.Text, fontSize = 12.sp)
            if (!sub.isNullOrBlank()) {
                Text(sub, color = PColors.TextWeak, fontSize = 9.sp, modifier = Modifier.padding(top = 1.dp))
            }
        }
        Switch(
            checked = checked,
            onCheckedChange = onChange,
            colors = SwitchDefaults.colors(
                checkedThumbColor = PColors.Accent,
                checkedTrackColor = PColors.Accent.copy(alpha = 0.45f),
                uncheckedThumbColor = PColors.TextWeak,
                uncheckedTrackColor = PColors.Border
            )
        )
    }
}

@Composable
private fun SpatialPad(spatial: Spatial, onChange: (Float, Float) -> Unit) {
    Column {
        Canvas(
            modifier = Modifier
                .fillMaxWidth()
                .height(132.dp)
                .pointerInput(Unit) {
                    detectDragGestures { change, _ ->
                        val nx = (change.position.x / size.width.toFloat() * 2f - 1f).coerceIn(-1f, 1f)
                        val ny = (change.position.y / size.height.toFloat() * 2f - 1f).coerceIn(-1f, 1f)
                        onChange(nx * 180f, -ny * 90f)
                    }
                }
        ) {
            val w = size.width
            val h = size.height
            val cx = w / 2f
            val cy = h / 2f
            drawRoundRect(Color(0xFF0C1015), cornerRadius = CornerRadius(12f, 12f))
            drawOval(
                color = Color(0xFF17202A),
                topLeft = Offset(w * 0.06f, h * 0.12f),
                size = Size(w * 0.88f, h * 0.76f)
            )
            drawOval(
                color = Color(0xFF2B3846),
                topLeft = Offset(w * 0.06f, h * 0.12f),
                size = Size(w * 0.88f, h * 0.76f),
                style = androidx.compose.ui.graphics.drawscope.Stroke(width = 1.2f)
            )
            drawLine(Color(0xFF2E3A48), Offset(w * 0.06f, cy), Offset(w * 0.94f, cy), 1f)
            drawLine(Color(0xFF2E3A48), Offset(cx, h * 0.12f), Offset(cx, h * 0.88f), 1f)
            drawOval(
                color = Color(0xFF26313D),
                topLeft = Offset(w * 0.27f, h * 0.29f),
                size = Size(w * 0.46f, h * 0.42f)
            )
            val px = cx + (spatial.azimuth.coerceIn(-180f, 180f) / 180f) * (w * 0.42f)
            val py = cy - (spatial.elevation.coerceIn(-90f, 90f) / 90f) * (h * 0.36f)
            drawCircle(PColors.Accent.copy(alpha = 0.16f), radius = 22f, center = Offset(px, py))
            drawCircle(PColors.Accent.copy(alpha = 0.45f), radius = 10f, center = Offset(px, py))
            drawCircle(PColors.Accent, radius = 4.5f, center = Offset(px, py))
        }
        Row(Modifier.fillMaxWidth().padding(top = 2.dp)) {
            Text(
                "方位 %+.0f°".format(spatial.azimuth),
                color = PColors.TextDim, fontSize = 10.sp, modifier = Modifier.weight(1f)
            )
            Text(
                "仰角 %+.0f°".format(spatial.elevation),
                color = PColors.TextDim, fontSize = 10.sp
            )
        }
    }
}

@Composable
private fun BandSelector(selected: Int, onSelect: (Int) -> Unit) {
    Row(
        modifier = Modifier.fillMaxWidth().padding(top = 6.dp),
        horizontalArrangement = Arrangement.spacedBy(3.dp)
    ) {
        for (i in 0 until 10) {
            val on = i == selected
            Box(
                modifier = Modifier
                    .weight(1f)
                    .height(26.dp)
                    .background(
                        if (on) PColors.Accent.copy(alpha = 0.30f) else PColors.SurfaceAlt,
                        RoundedCornerShape(4.dp)
                    )
                    .clickable { onSelect(i) },
                contentAlignment = Alignment.Center
            ) {
                Text(
                    CyrilDsp.CENTER_LABELS[i],
                    color = if (on) PColors.Accent else PColors.TextDim,
                    fontSize = 9.sp,
                    fontWeight = if (on) FontWeight.SemiBold else FontWeight.Normal
                )
            }
        }
    }
}

@Composable
private fun BandMeter(bands: List<CyrilDsp.DynBand>) {
    Canvas(modifier = Modifier.fillMaxWidth().height(38.dp).padding(top = 4.dp)) {
        val bw = size.width / 10f
        val centerY = size.height / 2f
        for (i in 0 until 10) {
            val b = bands[i]
            val hh = 3f + abs(b.rangeDb) / 12f * (size.height / 2f - 4f)
            val color = if (b.on) PColors.Accent.copy(alpha = 0.65f) else PColors.Border
            if (b.rangeDb >= 0f) {
                drawRoundRect(
                    color, Offset(i * bw + 2f, centerY - hh), Size(bw - 4f, hh),
                    CornerRadius(2f, 2f)
                )
            } else {
                drawRoundRect(
                    color, Offset(i * bw + 2f, centerY), Size(bw - 4f, hh),
                    CornerRadius(2f, 2f)
                )
            }
        }
        drawLine(Color(0xFF2E3A48), Offset(0f, centerY), Offset(size.width, centerY), 1f)
    }
}

@Composable
private fun SliderRow(
    label: String,
    value: Float,
    range: ClosedFloatingPointRange<Float>,
    enabled: Boolean,
    valueText: String,
    onChange: (Float) -> Unit
) {
    Row(verticalAlignment = Alignment.CenterVertically) {
        Text(
            label,
            color = if (enabled) PColors.Text else PColors.TextWeak,
            fontSize = 11.sp,
            modifier = Modifier.padding(end = 6.dp)
        )
        Slider(
            value = value.coerceIn(range.start, range.endInclusive),
            onValueChange = onChange,
            valueRange = range,
            enabled = enabled,
            colors = SliderDefaults.colors(
                thumbColor = PColors.Accent,
                activeTrackColor = PColors.Accent.copy(alpha = 0.6f),
                inactiveTrackColor = PColors.Border
            ),
            modifier = Modifier.weight(1f)
        )
        Text(valueText, color = PColors.TextWeak, fontSize = 10.sp, modifier = Modifier.padding(start = 4.dp))
    }
}
