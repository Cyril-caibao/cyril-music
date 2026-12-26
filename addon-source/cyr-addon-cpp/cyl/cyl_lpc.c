#include "cyl_internal.h"
#include <math.h>

#define MAX_LPC_ORDER 32

/* 固定预测器残差（与 FLAC 同构） */
int32_t cyl_fixed_residual(const int32_t *x, int i, int order) {
    switch (order) {
    case 0: return x[i];
    case 1: return x[i] - x[i-1];
    case 2: return x[i] - 2*x[i-1] + x[i-2];
    case 3: return x[i] - 3*x[i-1] + 3*x[i-2] - x[i-3];
    case 4: return x[i] - 4*x[i-1] + 6*x[i-2] - 4*x[i-3] + x[i-4];
    default: return x[i];
    }
}

/* 分析用的窗（Tukey 0.5） */
static double tukey(int i, int n) {
    double t = (double)i / (double)(n > 1 ? n - 1 : 1);
    const double alpha = 0.5;
    if (t < alpha / 2) return 0.5 * (1 + cos(M_PI * (2 * t / alpha - 1)));
    if (t > 1 - alpha / 2) return 0.5 * (1 + cos(M_PI * (2 * t / alpha - 2 + 1 / alpha)));
    return 1.0;
}

static double welch(int i, int n) {
    double t = ((double)i - (double)(n - 1) / 2.0) / ((double)(n - 1) / 2.0);
    return 1.0 - t * t;
}

/* 自相关 + Levinson-Durbin。a_out 步幅固定 MAX_LPC_ORDER=32，行 o-1 是 o 阶预测系数。 */
static void levinson_win(const int32_t *x, int n, int max_order, double *a_out, double *err_out, int win) {
    double ac[MAX_LPC_ORDER + 1];
    memset(ac, 0, sizeof(ac));
    double *w = (double *)malloc(sizeof(double) * (size_t)n);
    for (int i = 0; i < n; i++) {
        double g = 1.0;
        if (win == 1) g = tukey(i, n);
        else if (win == 2) g = welch(i, n);
        else if (win == 3) { double t = (double)i / (double)(n > 1 ? n - 1 : 1); g = 0.5 * (1.0 - cos(2.0 * M_PI * t)); }
        w[i] = (double)x[i] * g;
    }
    for (int lag = 0; lag <= max_order; lag++) {
        double s = 0;
        for (int i = lag; i < n; i++) s += w[i] * w[i - lag];
        ac[lag] = s;
    }
    free(w);

    double a[MAX_LPC_ORDER + 1], tmp[MAX_LPC_ORDER + 1];
    memset(a, 0, sizeof(a));
    double err = ac[0];
    if (err <= 1e-9) { if (err_out) *err_out = 0; return; }

    for (int o = 1; o <= max_order; o++) {
        double k = -ac[o];
        for (int j = 1; j < o; j++) k -= a[j] * ac[o - j];
        k /= err;
        a[o] = k;
        memcpy(tmp, a, sizeof(double) * (size_t)(o + 1));
        for (int j = 1; j < o; j++) a[j] = tmp[j] + k * tmp[o - j];
        err *= (1.0 - k * k);
        if (err <= 1e-9) err = 1e-9;
        /* Levinson 给出的是白化滤波器 A(z)=1+Σa_j z^-j，预测系数为其相反数 */
        for (int j = 1; j <= o; j++) a_out[(o - 1) * MAX_LPC_ORDER + (j - 1)] = -a[j];
    }
    if (err_out) *err_out = err;
}

/* 量化 LPC 系数，返回 shift */
int cyl_lpc_quantize(const double *a, int order, int precision, int32_t *q, int *shift) {
    double maxabs = 0;
    for (int i = 0; i < order; i++) { double v = fabs(a[i]); if (v > maxabs) maxabs = v; }
    int s = precision - 1;
    while (s > -15 && maxabs * pow(2.0, s) > (double)((1 << (precision - 1)) - 1)) s--;
    while (s < 15 && maxabs * pow(2.0, s + 1) <= (double)((1 << (precision - 1)) - 1)) s++;
    int lim = (1 << (precision - 1)) - 1;
    for (int i = 0; i < order; i++) {
        double v = a[i] * pow(2.0, s);
        int32_t r = (int32_t)(v >= 0 ? (v + 0.5) : (v - 0.5));
        if (r > lim) r = lim; else if (r < -lim) r = -lim;
        q[i] = r;
    }
    *shift = s;
    return 0;
}

/* 用整数系数算预测值（编解码必须调用同一函数） */
static inline int32_t lpc_predict(const int32_t *x, const int32_t *q, int order, int shift) {
    int64_t s = 0;
    for (int i = 0; i < order; i++) s += (int64_t)q[i] * (int64_t)x[-1 - i];
    return (int32_t)(s >> shift);
}

/* 在 x[0..n) 上试 order 阶，返回估计码价（bits），residual 写到 res[order..n) */
double cyl_lpc_try(const int32_t *x, int n, int order, const double *coef, int precision,
                   int32_t *res, int *shift_out, int32_t *q_out) {
    int32_t q[MAX_LPC_ORDER];
    int shift = 0;
    cyl_lpc_quantize(coef, order, precision, q, &shift);
    memcpy(res, x, sizeof(int32_t) * (size_t)order);   /* warmup */
    double sum_abs = 0;
    for (int i = order; i < n; i++) {
        int32_t p = lpc_predict(x + i, q, order, shift);
        int32_t r = x[i] - p;
        res[i] = r;
        sum_abs += fabs((double)r);
    }
    if (shift_out) *shift_out = shift;
    if (q_out) memcpy(q_out, q, sizeof(int32_t) * (size_t)order);
    (void)sum_abs;
    uint64_t rice_bits = 0;
    cyl_rice_best_k(res + order, n - order, &rice_bits);
    return (double)rice_bits + (double)order * (double)(precision + 1) + 24.0;
}

/* 对外：win 0=不加窗 1=Tukey(0.5) 2=Welch */
int cyl_lpc_analyze_win(const int32_t *x, int n, int max_order, double *a_out, int win) {
    if (max_order > MAX_LPC_ORDER) max_order = MAX_LPC_ORDER;
    memset(a_out, 0, sizeof(double) * (size_t)(MAX_LPC_ORDER * MAX_LPC_ORDER));
    if (n < max_order + 2) return 0;
    levinson_win(x, n, max_order, a_out, NULL, win);
    return max_order;
}

/* 残差恢复的公共入口：给定阶数与系数，重建一个采样 */
int32_t cyl_lpc_restore(int32_t resid, const int32_t *x, const int32_t *q, int order, int shift) {
    return resid + lpc_predict(x, q, order, shift);
}

/* 固定预测器恢复 */
int32_t cyl_fixed_restore(int32_t resid, const int32_t *x, int order) {
    switch (order) {
    case 0: return resid;
    case 1: return resid + x[-1];
    case 2: return resid + 2*x[-1] - x[-2];
    case 3: return resid + 3*x[-1] - 3*x[-2] + x[-3];
    case 4: return resid + 4*x[-1] - 6*x[-2] + 4*x[-3] - x[-4];
    default: return resid;
    }
}

int cyl_lpc_analyze(const int32_t *x, int n, int max_order, double *a_out) {
    return cyl_lpc_analyze_win(x, n, max_order, a_out, 1);
}

/* 编译期已知阶数的 LPC 恢复：内层 k 循环完全展开，系数驻留寄存器，省掉运行期边界判断与
   每采样重新寻址；4 路独立 int64 累加器拆开 MADD 依赖链。 */
#define CYL_LPC_SPEC(O)                                                              \
    static void lpc_restore_o##O(int32_t * restrict out, const int32_t * restrict res, \
                                 int n, const int32_t * restrict q, int shift) {      \
        for (int i = O; i < n; i++) {                                                \
            const int32_t *y = out + i - 1;                                          \
            int64_t s0 = 0, s1 = 0, s2 = 0, s3 = 0;                                  \
            for (int k = 0; k + 4 <= O; k += 4) {                                    \
                s0 += (int64_t)q[k]     * (int64_t)y[-k];                            \
                s1 += (int64_t)q[k + 1] * (int64_t)y[-k - 1];                        \
                s2 += (int64_t)q[k + 2] * (int64_t)y[-k - 2];                        \
                s3 += (int64_t)q[k + 3] * (int64_t)y[-k - 3];                        \
            }                                                                        \
            int64_t s = (s0 + s1) + (s2 + s3);                                       \
            for (int k = (O / 4) * 4; k < O; k++)                                    \
                s += (int64_t)q[k] * (int64_t)y[-k];                                 \
            out[i] = res[i] + (int32_t)(s >> shift);                                 \
        }                                                                            \
    }
CYL_LPC_SPEC(1)  CYL_LPC_SPEC(2)  CYL_LPC_SPEC(3)  CYL_LPC_SPEC(4)
CYL_LPC_SPEC(5)  CYL_LPC_SPEC(6)  CYL_LPC_SPEC(7)  CYL_LPC_SPEC(8)
CYL_LPC_SPEC(9)  CYL_LPC_SPEC(10) CYL_LPC_SPEC(11) CYL_LPC_SPEC(12)
CYL_LPC_SPEC(13) CYL_LPC_SPEC(14) CYL_LPC_SPEC(15) CYL_LPC_SPEC(16)
CYL_LPC_SPEC(20) CYL_LPC_SPEC(24) CYL_LPC_SPEC(28) CYL_LPC_SPEC(32)

/* 整块 LPC 恢复。把系数拷到局部数组并声明 restrict，避免编译器每采样重读 q / 误判 out 与 res 别名；
   4 路独立累加器把 int64 MADD 的依赖链拆开。常见阶数走编译期展开的专用版本。 */
void cyl_lpc_restore_block(int32_t * restrict out, const int32_t * restrict res, int n,
                           const int32_t * restrict q_in, int order, int shift) {
    if (order <= 0) {
        for (int i = 0; i < n; i++) out[i] = res[i];
        return;
    }
    int32_t qs[32];
#define CYL_LPC_CASE(O)                                                              \
    case O:                                                                          \
        if (n <= O) return;                                                          \
        for (int k = 0; k < O; k++) qs[k] = q_in[k];                                 \
        lpc_restore_o##O(out, res, n, qs, shift);                                    \
        return;
    switch (order) {
    CYL_LPC_CASE(1)  CYL_LPC_CASE(2)  CYL_LPC_CASE(3)  CYL_LPC_CASE(4)
    CYL_LPC_CASE(5)  CYL_LPC_CASE(6)  CYL_LPC_CASE(7)  CYL_LPC_CASE(8)
    CYL_LPC_CASE(9)  CYL_LPC_CASE(10) CYL_LPC_CASE(11) CYL_LPC_CASE(12)
    CYL_LPC_CASE(13) CYL_LPC_CASE(14) CYL_LPC_CASE(15) CYL_LPC_CASE(16)
    CYL_LPC_CASE(20) CYL_LPC_CASE(24) CYL_LPC_CASE(28) CYL_LPC_CASE(32)
    default: break;
    }
#undef CYL_LPC_CASE
    int32_t q[32];
    for (int k = 0; k < order; k++) q[k] = q_in[k];
    int i = order;
    for (; i + 1 < n; i++) {
        const int32_t *y = out + i - 1;
        int64_t s0 = 0, s1 = 0, s2 = 0, s3 = 0;
        int k = 0;
        for (; k + 4 <= order; k += 4) {
            s0 += (int64_t)q[k]     * (int64_t)y[-k];
            s1 += (int64_t)q[k + 1] * (int64_t)y[-k - 1];
            s2 += (int64_t)q[k + 2] * (int64_t)y[-k - 2];
            s3 += (int64_t)q[k + 3] * (int64_t)y[-k - 3];
        }
        int64_t s = (s0 + s1) + (s2 + s3);
        for (; k < order; k++) s += (int64_t)q[k] * (int64_t)y[-k];
        out[i] = res[i] + (int32_t)(s >> shift);
    }
    for (; i < n; i++) {
        const int32_t *y = out + i - 1;
        int64_t s = 0;
        for (int k = 0; k < order; k++) s += (int64_t)q[k] * (int64_t)y[-k];
        out[i] = res[i] + (int32_t)(s >> shift);
    }
}
