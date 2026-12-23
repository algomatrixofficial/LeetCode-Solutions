/*
Brute Force

class Solution {
    public double extremumRatioSum(int[] nums) {
        int n = nums.length;
        double total = 0;
        for (int i = 0; i < n; i++) {
            int mx = nums[i], mn = nums[i];
            for (int j = i; j < n; j++) {
                mx = Math.max(mx, nums[j]);
                mn = Math.min(mn, nums[j]);
                total += (double) mx / mn;
            }
        }
        return total;
    }
}
*/

class Solution {
    int[] a;

    double solve(int lo, int hi) {
        if (lo == hi) return 1.0;
        int mid = (lo + hi) / 2;
        double res = solve(lo, mid) + solve(mid + 1, hi);
        int m = hi - mid;
        int[] rmx = new int[m], rmn = new int[m];
        double[] pmx = new double[m + 1], pinv = new double[m + 1], prat = new double[m + 1];
        int cx = 0, cn = Integer.MAX_VALUE;
        for (int t = 0; t < m; t++) {
            cx = Math.max(cx, a[mid + 1 + t]);
            cn = Math.min(cn, a[mid + 1 + t]);
            rmx[t] = cx;
            rmn[t] = cn;
            pmx[t + 1] = pmx[t] + cx;
            pinv[t + 1] = pinv[t] + 1.0 / cn;
            prat[t + 1] = prat[t] + (double) cx / cn;
        }
        int p1 = 0, p2 = 0, lx = 0, ln = Integer.MAX_VALUE;
        for (int i = mid; i >= lo; i--) {
            lx = Math.max(lx, a[i]);
            ln = Math.min(ln, a[i]);
            while (p1 < m && rmx[p1] <= lx) p1++;
            while (p2 < m && rmn[p2] >= ln) p2++;
            int x = Math.min(p1, p2), y = Math.max(p1, p2);
            res += (double) x * lx / ln;
            if (p1 < p2) res += (pmx[y] - pmx[x]) / ln;
            else res += lx * (pinv[y] - pinv[x]);
            res += prat[m] - prat[y];
        }
        return res;
    }

    public double extremumRatioSum(int[] nums) {
        a = nums;
        return solve(0, a.length - 1);
    }
}
