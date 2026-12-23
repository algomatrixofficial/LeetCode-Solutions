/*
Brute Force

long long extremumRatioSum(int* nums, int numsSize) {
    long long total = 0;
    for (int i = 0; i < numsSize; i++) {
        int mx = nums[i], mn = nums[i];
        for (int j = i; j < numsSize; j++) {
            if (nums[j] > mx) mx = nums[j];
            if (nums[j] < mn) mn = nums[j];
            total += mx / mn;
        }
    }
    return total;
}
*/

long long extremumRatioSum(int* a, int n) {
    int levels = 1;
    while ((1 << levels) <= n) levels++;
    int** sp = malloc(levels * sizeof(int*));
    sp[0] = a;
    for (int j = 1; j < levels; j++) {
        int h = 1 << (j - 1), len = n - (1 << j) + 1;
        sp[j] = malloc(len * sizeof(int));
        for (int i = 0; i < len; i++) sp[j][i] = sp[j - 1][i] > sp[j - 1][i + h] ? sp[j - 1][i] : sp[j - 1][i + h];
    }
    int* lg = calloc(n + 1, sizeof(int));
    for (int i = 2; i <= n; i++) lg[i] = lg[i / 2] + 1;
    int* pl = malloc(n * sizeof(int));
    int* nr = malloc(n * sizeof(int));
    int* st = malloc(n * sizeof(int));
    int top = 0;
    for (int i = 0; i < n; i++) {
        nr[i] = n;
        while (top > 0 && a[st[top - 1]] > a[i]) nr[st[--top]] = i;
        pl[i] = top > 0 ? st[top - 1] : -1;
        st[top++] = i;
    }
    long long total = 0;
    for (int i = 0; i < n; i++) {
        long long v = a[i];
        int L = pl[i], R = nr[i];
        long long tot = (long long)(i - L) * (R - i);
        total += tot;
        long long lmax = 0, rmx = 0;
        if (i - 1 > L) {
            int k = lg[i - 1 - L];
            int x1 = sp[k][L + 1], x2 = sp[k][i - (1 << k)];
            lmax = x1 > x2 ? x1 : x2;
        }
        if (R - 1 > i) {
            int k = lg[R - 1 - i];
            int x1 = sp[k][i + 1], x2 = sp[k][R - (1 << k)];
            rmx = x1 > x2 ? x1 : x2;
        }
        long long hi = lmax > rmx ? lmax : rmx;
        int p = i - 1, q = i + 1;
        for (long long x = 2 * v; x <= hi; x += v) {
            int lp = L, rq = R;
            if (x <= lmax) {
                int b = 0;
                while (p - (1 << b) + 1 > L && sp[b][p - (1 << b) + 1] < x) {
                    p -= 1 << b;
                    b++;
                }
                while (b > 0) {
                    b--;
                    int s = p - (1 << b) + 1;
                    if (s > L && sp[b][s] < x) p = s - 1;
                }
                lp = p;
            }
            if (x <= rmx) {
                int b = 0;
                while (q + (1 << b) - 1 < R && sp[b][q] < x) {
                    q += 1 << b;
                    b++;
                }
                while (b > 0) {
                    b--;
                    if (q + (1 << b) - 1 < R && sp[b][q] < x) q += 1 << b;
                }
                rq = q;
            }
            total += tot - (long long)(i - lp) * (rq - i);
        }
    }
    for (int j = 1; j < levels; j++) free(sp[j]);
    free(sp);
    free(lg);
    free(pl);
    free(nr);
    free(st);
    return total;
}
