/*
Brute Force

function extremumRatioSum(nums: number[]): number {
    const n = nums.length;
    let total = 0;
    for (let i = 0; i < n; i++) {
        let mx = nums[i], mn = nums[i];
        for (let j = i; j < n; j++) {
            mx = Math.max(mx, nums[j]);
            mn = Math.min(mn, nums[j]);
            total += mx / mn;
        }
    }
    return total;
}
*/

function extremumRatioSum(nums: number[]): number {
    const a = nums;
    const solve = (lo: number, hi: number): number => {
        if (lo === hi) return 1;
        const mid = (lo + hi) >> 1;
        let res = solve(lo, mid) + solve(mid + 1, hi);
        const m = hi - mid;
        const rmx = new Int32Array(m), rmn = new Int32Array(m);
        const pmx = new Float64Array(m + 1), pinv = new Float64Array(m + 1), prat = new Float64Array(m + 1);
        let cx = 0, cn = Infinity;
        for (let t = 0; t < m; t++) {
            cx = Math.max(cx, a[mid + 1 + t]);
            cn = Math.min(cn, a[mid + 1 + t]);
            rmx[t] = cx;
            rmn[t] = cn;
            pmx[t + 1] = pmx[t] + cx;
            pinv[t + 1] = pinv[t] + 1 / cn;
            prat[t + 1] = prat[t] + cx / cn;
        }
        let p1 = 0, p2 = 0, lx = 0, ln = Infinity;
        for (let i = mid; i >= lo; i--) {
            lx = Math.max(lx, a[i]);
            ln = Math.min(ln, a[i]);
            while (p1 < m && rmx[p1] <= lx) p1++;
            while (p2 < m && rmn[p2] >= ln) p2++;
            const x = Math.min(p1, p2), y = Math.max(p1, p2);
            res += x * lx / ln;
            res += p1 < p2 ? (pmx[y] - pmx[x]) / ln : lx * (pinv[y] - pinv[x]);
            res += prat[m] - prat[y];
        }
        return res;
    };
    return solve(0, a.length - 1);
}
