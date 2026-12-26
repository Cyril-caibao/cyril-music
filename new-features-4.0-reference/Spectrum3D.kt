package com.multitrack.app.player.ui

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.gestures.detectDragGestures
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.runtime.withFrameNanos
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.input.pointer.pointerInput
import com.multitrack.app.player.playback.CyrilDsp
import kotlinx.coroutines.delay
import kotlin.math.PI
import kotlin.math.cos
import kotlin.math.sin

/**
 * 3D 环形频谱：48 根柱子绕椭圆排布，近大远小、近亮远暗；
 * 中间是一颗跟着低频呼吸的球。数据来自 [CyrilDsp.spectrum]（音频线程实时发布）。
 *
 * 它和「3D 空间声场」是两件事：一个给耳朵，一个给眼睛；用户说 3D 有歧义就两个都做。
 */
@Composable
fun Spectrum3D(playing: Boolean, modifier: Modifier = Modifier) {
    var tick by remember { mutableStateOf(0) }
    var spin by remember { mutableStateOf(0f) }
    var drag by remember { mutableStateOf(0f) }
    var lastNanos by remember { mutableStateOf(0L) }

    LaunchedEffect(playing) {
        lastNanos = 0L
        while (true) {
            if (!playing) {
                // 暂停时降到 ~8fps，别让静态频谱一直跑满 60fps 耗电
                delay(120)
                tick++
                continue
            }
            withFrameNanos { now ->
                if (lastNanos != 0L) {
                    spin += (now - lastNanos) / 1_000_000_000f * 0.36f
                }
                lastNanos = now
                tick++
            }
        }
    }

    // 读 tick 让 Canvas 每帧重绘；频谱本身是 volatile 数组，不必做成 Compose 状态
    @Suppress("UNUSED_VARIABLE")
    val repaint = tick

    Canvas(
        modifier = modifier
            .fillMaxSize()
            .pointerInput(Unit) {
                detectDragGestures { change, dragAmount ->
                    change.consume()
                    drag += dragAmount.x / 260f
                }
            }
    ) {
        val w = size.width
        val h = size.height
        val cx = w / 2f
        val cy = h / 2f
        val radius = minOf(w, h) * 0.36f
        val spec = CyrilDsp.spectrum
        val level = CyrilDsp.level.coerceIn(0f, 1f)
        val rot = spin + drag

        // 背景光晕
        drawCircle(
            brush = Brush.radialGradient(
                colors = listOf(
                    PColors.Accent.copy(alpha = 0.10f + level * 0.10f),
                    Color.Transparent
                ),
                center = Offset(cx, cy),
                radius = radius * 1.75f
            ),
            radius = radius * 1.75f,
            center = Offset(cx, cy)
        )

        // 透视椭圆
        drawOval(
            color = Color(0xFF24303A),
            topLeft = Offset(cx - radius, cy - radius * 0.52f),
            size = androidx.compose.ui.geometry.Size(radius * 2f, radius * 1.04f),
            style = androidx.compose.ui.graphics.drawscope.Stroke(width = 1.2f)
        )
        drawOval(
            color = Color(0xFF182129),
            topLeft = Offset(cx - radius * 0.62f, cy - radius * 0.32f),
            size = androidx.compose.ui.geometry.Size(radius * 1.24f, radius * 0.64f),
            style = androidx.compose.ui.graphics.drawscope.Stroke(width = 1f)
        )

        val bars = 48
        for (i in 0 until bars) {
            val angle = i.toFloat() / bars * 2f * PI.toFloat() + rot
            val ca = cos(angle)
            val sa = sin(angle)
            val depth = (sa + 1f) / 2f                 // 0 = 最后，1 = 最前
            val x = cx + ca * radius * (0.94f + depth * 0.06f)
            val y = cy + sa * radius * 0.50f
            val v = spec.getOrElse((i * spec.size / bars) % spec.size) { 0f }
            val barH = 4f + v * radius * (0.50f + depth * 0.55f)
            val alpha = 0.18f + depth * 0.72f
            val color = if (depth > 0.5f) PColors.Accent else PColors.Accent.copy(alpha = 0.55f)
            drawLine(
                color = color.copy(alpha = alpha),
                start = Offset(x, y),
                end = Offset(x, y - barH),
                strokeWidth = 2.2f + depth * 2.6f
            )
            // 柱顶亮点
            drawCircle(
                color = color.copy(alpha = alpha * 0.9f),
                radius = 1.4f + depth * 1.8f,
                center = Offset(x, y - barH)
            )
        }

        // 中心球：低频越强越大
        val low = spec.take(4).average().toFloat().coerceIn(0f, 1f)
        val orb = radius * (0.16f + low * 0.10f + level * 0.05f)
        drawCircle(
            brush = Brush.radialGradient(
                colors = listOf(
                    Color.White.copy(alpha = 0.75f),
                    PColors.Accent.copy(alpha = 0.75f),
                    PColors.Accent.copy(alpha = 0.05f)
                ),
                center = Offset(cx, cy),
                radius = orb * 1.8f
            ),
            radius = orb * 1.8f,
            center = Offset(cx, cy)
        )
        drawCircle(color = Color.Black.copy(alpha = 0.35f), radius = orb * 0.55f, center = Offset(cx, cy))
        drawCircle(color = PColors.Accent.copy(alpha = 0.9f), radius = 2.2f, center = Offset(cx, cy))
    }
}
