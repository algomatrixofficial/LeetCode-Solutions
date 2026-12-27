/*
Brute Force

class Solution {
    int gcd(int a, int b) {
        while (b != 0) {
            int t = a % b;
            a = b;
            b = t;
        }
        return a;
    }

    public long[] countSubarrays(int[] nums, int[][] queries) {
        long[] ans = new long[queries.length];
        for (int k = 0; k < queries.length; k++) {
            int l = queries[k][0], r = queries[k][1];
            for (int i = l; i <= r; i++) {
                int a = nums[i], g = nums[i];
                for (int j = i; j <= r; j++) {
                    a &= nums[j];
                    g = gcd(g, nums[j]);
                    if (a == g) ans[k]++;
                }
            }
        }
        return ans;
    }
}
*/

class Solution {
    int n;
    long[] b1, b2;

    int gcd(int a, int b) {
        while (b != 0) {
            int t = a % b;
            a = b;
            b = t;
        }
        return a;
    }

    void add(long[] b, int i, long v) {
        for (i++; i <= n + 1; i += i & -i) b[i] += v;
    }

    long pre(long[] b, int i) {
        long s = 0;
        for (i++; i > 0; i -= i & -i) s += b[i];
        return s;
    }

    long prefixSum(int i) {
        if (i < 0) return 0;
        return pre(b1, i) * (i + 1) - pre(b2, i);
    }

    public long[] countSubarrays(int[] nums, int[][] queries) {
        n = nums.length;
        b1 = new long[n + 2];
        b2 = new long[n + 2];
        int m = queries.length;
        int[] head = new int[n], link = new int[m];
        java.util.Arrays.fill(head, -1);
        for (int k = 0; k < m; k++) {
            link[k] = head[queries[k][1]];
            head[queries[k][1]] = k;
        }
        long[] ans = new long[m];
        int cap = 70;
        int[] ga = new int[cap], gg = new int[cap], glo = new int[cap], ghi = new int[cap];
        int[] na = new int[cap], ng = new int[cap], nlo = new int[cap], nhi = new int[cap];
        int size = 0;
        for (int j = 0; j < n; j++) {
            int x = nums[j], cnt = 0;
            for (int k = 0; k < size; k++) {
                int a = ga[k] & x, g = gcd(gg[k], x);
                if (cnt > 0 && na[cnt - 1] == a && ng[cnt - 1] == g) nhi[cnt - 1] = ghi[k];
                else {
                    na[cnt] = a;
                    ng[cnt] = g;
                    nlo[cnt] = glo[k];
                    nhi[cnt] = ghi[k];
                    cnt++;
                }
            }
            if (cnt > 0 && na[cnt - 1] == x && ng[cnt - 1] == x) nhi[cnt - 1] = j;
            else {
                na[cnt] = x;
                ng[cnt] = x;
                nlo[cnt] = j;
                nhi[cnt] = j;
                cnt++;
            }
            int[] t;
            t = ga; ga = na; na = t;
            t = gg; gg = ng; ng = t;
            t = glo; glo = nlo; nlo = t;
            t = ghi; ghi = nhi; nhi = t;
            size = cnt;
            for (int k = 0; k < size; k++) {
                if (ga[k] == gg[k]) {
                    int l = glo[k], r = ghi[k];
                    add(b1, l, 1);
                    add(b1, r + 1, -1);
                    add(b2, l, l);
                    add(b2, r + 1, -(r + 1));
                }
            }
            for (int k = head[j]; k != -1; k = link[k]) ans[k] = prefixSum(j) - prefixSum(queries[k][0] - 1);
        }
        return ans;
    }
}
