#ifndef CYL_DSP_H
#define CYL_DSP_H
#include <stddef.h>
#include <stdint.h>

/* 3D 空间声场 + 多段图形均衡的流式原生实现（与 Java CyrDsp.apply 同一算法，可分段喂入）。
 * 支持播放中按时间段切换整组参数（3D 空间 + 图形均衡）。 */
typedef struct CylDsp CylDsp;

/* band_params: 每段 6 个 float: freq, threshold, ratio, attack(ms), release(ms), range(dB) */
CylDsp *cyl_dsp_create(int rate, float mix, int spatial, int width,
                       const float *band_params, int nb);
/* 切换参数，保留滤波器/空间状态，避免时间边界产生明显断层。
 * 返回 0 成功，-1 参数非法。 */
int cyl_dsp_set_params(CylDsp *d, float mix, int spatial, int width,
                       const float *band_params, int nb);
/* 就地处理 frames 个立体声 16bit LE 帧（bytes 长度 = frames * 4）。返回 0 成功。 */
int cyl_dsp_process(CylDsp *d, uint8_t *bytes, size_t frames);
void cyl_dsp_destroy(CylDsp *d);

#endif
