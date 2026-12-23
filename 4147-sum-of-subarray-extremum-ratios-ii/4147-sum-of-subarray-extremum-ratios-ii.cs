/*
Brute Force

public class Solution {
    public double ExtremumRatioSum(int[] nums) {
        int n = nums.Length;
        double total = 0;
        for (int i = 0; i < n; i++) {
            int mx = nums[i], mn = nums[i];
            for (int j = i; j < n; j++) {
                mx = Math.Max(mx, nums[j]);
                mn = Math.Min(mn, nums[j]);
                total += (double)mx / mn;
            }
        }
        return total;
    }
}
*/

public class Solution {
    int[] a;

    double Solve(int lo, int hi) {
        if (lo == hi) return 1.0;
        int mid = (lo + hi) / 2;
        double res = Solve(lo, mid) + Solve(mid + 1, hi);
        int m = hi - mid;
        int[] rmx = new int[m], rmn = new int[m];
        double[] pmx = new double[m + 1], pinv = new double[m + 1], prat = new double[m + 1];
        int cx = 0, cn = int.MaxValue;
        for (int t = 0; t < m; t++) {
            cx = Math.Max(cx, a[mid + 1 + t]);
            cn = Math.Min(cn, a[mid + 1 + t]);
            rmx[t] = cx;
            rmn[t] = cn;
            pmx[t + 1] = pmx[t] + cx;
            pinv[t + 1] = pinv[t] + 1.0 / cn;
            prat[t + 1] = prat[t] + (double)cx / cn;
        }
        int p1 = 0, p2 = 0, lx = 0, ln = int.MaxValue;
        for (int i = mid; i >= lo; i--) {
            lx = Math.Max(lx, a[i]);
            ln = Math.Min(ln, a[i]);
            while (p1 < m && rmx[p1] <= lx) p1++;
            while (p2 < m && rmn[p2] >= ln) p2++;
            int x = Math.Min(p1, p2), y = Math.Max(p1, p2);
            res += (double)x * lx / ln;
            if (p1 < p2) res += (pmx[y] - pmx[x]) / ln;
            else res += lx * (pinv[y] - pinv[x]);
            res += prat[m] - prat[y];
        }
        return res;
    }

    public double ExtremumRatioSum(int[] nums) {
        a = nums;
        return Solve(0, a.Length - 1);
    }
}
