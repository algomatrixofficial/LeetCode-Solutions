/*
Brute Force

public class Solution {
    public long ExtremumRatioSum(int[] nums) {
        int n = nums.Length;
        long total = 0;
        for (int i = 0; i < n; i++) {
            int mx = nums[i], mn = nums[i];
            for (int j = i; j < n; j++) {
                mx = Math.Max(mx, nums[j]);
                mn = Math.Min(mn, nums[j]);
                total += mx / mn;
            }
        }
        return total;
    }
}
*/

public class Solution {
    public long ExtremumRatioSum(int[] a) {
        int n = a.Length;
        int levels = 1;
        while ((1 << levels) <= n) levels++;
        int[][] sp = new int[levels][];
        sp[0] = (int[])a.Clone();
        for (int j = 1; j < levels; j++) {
            int h = 1 << (j - 1);
            sp[j] = new int[n - (1 << j) + 1];
            for (int i = 0; i < sp[j].Length; i++) sp[j][i] = Math.Max(sp[j - 1][i], sp[j - 1][i + h]);
        }
        int[] lg = new int[n + 1];
        for (int i = 2; i <= n; i++) lg[i] = lg[i / 2] + 1;
        int[] pl = new int[n], nr = new int[n], st = new int[n];
        int top = 0;
        for (int i = 0; i < n; i++) {
            nr[i] = n;
            while (top > 0 && a[st[top - 1]] > a[i]) nr[st[--top]] = i;
            pl[i] = top > 0 ? st[top - 1] : -1;
            st[top++] = i;
        }
        long total = 0;
        for (int i = 0; i < n; i++) {
            long v = a[i];
            int L = pl[i], R = nr[i];
            long tot = (long)(i - L) * (R - i);
            total += tot;
            long lmax = 0, rmx = 0;
            if (i - 1 > L) {
                int k = lg[i - 1 - L];
                lmax = Math.Max(sp[k][L + 1], sp[k][i - (1 << k)]);
            }
            if (R - 1 > i) {
                int k = lg[R - 1 - i];
                rmx = Math.Max(sp[k][i + 1], sp[k][R - (1 << k)]);
            }
            long hi = Math.Max(lmax, rmx);
            int p = i - 1, q = i + 1;
            for (long x = 2 * v; x <= hi; x += v) {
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
                total += tot - (long)(i - lp) * (rq - i);
            }
        }
        return total;
    }
}
