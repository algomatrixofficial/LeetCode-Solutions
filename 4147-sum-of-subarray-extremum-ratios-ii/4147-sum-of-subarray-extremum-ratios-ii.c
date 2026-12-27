/*
Brute Force

double extremumRatioSum(int* nums, int numsSize) {
    double total = 0;
    for (int i = 0; i < numsSize; i++) {
        int mx = nums[i], mn = nums[i];
        for (int j = i; j < numsSize; j++) {
            if (nums[j] > mx) mx = nums[j];
            if (nums[j] < mn) mn = nums[j];
            total += (double)mx / mn;
        }
    }
    return total;
}
*/

int *rmxBuf, *rmnBuf;
double *pmxBuf, *pinvBuf, *pratBuf;

double solveRange(int* a, int lo, int hi) {
    if (lo == hi) return 1.0;
    int mid = (lo + hi) / 2;
    double res = solveRange(a, lo, mid) + solveRange(a, mid + 1, hi);
    int m = hi - mid;
    int *rmx = rmxBuf, *rmn = rmnBuf;
    double *pmx = pmxBuf, *pinv = pinvBuf, *prat = pratBuf;
    pmx[0] = pinv[0] = prat[0] = 0;
    int cx = 0, cn = 2147483647;
    for (int t = 0; t < m; t++) {
        if (a[mid + 1 + t] > cx) cx = a[mid + 1 + t];
        if (a[mid + 1 + t] < cn) cn = a[mid + 1 + t];
        rmx[t] = cx;
        rmn[t] = cn;
        pmx[t + 1] = pmx[t] + cx;
        pinv[t + 1] = pinv[t] + 1.0 / cn;
        prat[t + 1] = prat[t] + (double)cx / cn;
    }
    int p1 = 0, p2 = 0, lx = 0, ln = 2147483647;
    for (int i = mid; i >= lo; i--) {
        if (a[i] > lx) lx = a[i];
        if (a[i] < ln) ln = a[i];
        while (p1 < m && rmx[p1] <= lx) p1++;
        while (p2 < m && rmn[p2] >= ln) p2++;
        int x = p1 < p2 ? p1 : p2, y = p1 < p2 ? p2 : p1;
        res += (double)x * lx / ln;
        if (p1 < p2) res += (pmx[y] - pmx[x]) / ln;
        else res += lx * (pinv[y] - pinv[x]);
        res += prat[m] - prat[y];
    }
    return res;
}

double extremumRatioSum(int* nums, int numsSize) {
    rmxBuf = malloc((numsSize + 1) * sizeof(int));
    rmnBuf = malloc((numsSize + 1) * sizeof(int));
    pmxBuf = malloc((numsSize + 2) * sizeof(double));
    pinvBuf = malloc((numsSize + 2) * sizeof(double));
    pratBuf = malloc((numsSize + 2) * sizeof(double));
    double res = solveRange(nums, 0, numsSize - 1);
    free(rmxBuf);
    free(rmnBuf);
    free(pmxBuf);
    free(pinvBuf);
    free(pratBuf);
    return res;
}
