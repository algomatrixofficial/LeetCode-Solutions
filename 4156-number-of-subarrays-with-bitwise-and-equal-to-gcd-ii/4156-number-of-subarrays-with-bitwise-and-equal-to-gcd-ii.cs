/*
Brute Force

public class Solution {
    int Gcd(int a, int b) {
        while (b != 0) {
            int t = a % b;
            a = b;
            b = t;
        }
        return a;
    }

    public long[] CountSubarrays(int[] nums, int[][] queries) {
        long[] ans = new long[queries.Length];
        for (int k = 0; k < queries.Length; k++) {
            int l = queries[k][0], r = queries[k][1];
            for (int i = l; i <= r; i++) {
                int a = nums[i], g = nums[i];
                for (int j = i; j <= r; j++) {
                    a &= nums[j];
                    g = Gcd(g, nums[j]);
                    if (a == g) ans[k]++;
                }
            }
        }
        return ans;
    }
}
*/

public class Solution {
    int n;
    long[] b1, b2;

    int Gcd(int a, int b) {
        while (b != 0) {
            int t = a % b;
            a = b;
            b = t;
        }
        return a;
    }

    void Add(long[] b, int i, long v) {
        for (i++; i <= n + 1; i += i & -i) b[i] += v;
    }

    long Pre(long[] b, int i) {
        long s = 0;
        for (i++; i > 0; i -= i & -i) s += b[i];
        return s;
    }

    long PrefixSum(int i) {
        if (i < 0) return 0;
        return Pre(b1, i) * (i + 1) - Pre(b2, i);
    }

    public long[] CountSubarrays(int[] nums, int[][] queries) {
        n = nums.Length;
        b1 = new long[n + 2];
        b2 = new long[n + 2];
        var byRight = new List<int>[n];
        for (int j = 0; j < n; j++) byRight[j] = new List<int>();
        for (int k = 0; k < queries.Length; k++) byRight[queries[k][1]].Add(k);
        long[] ans = new long[queries.Length];
        var groups = new List<int[]>();
        for (int j = 0; j < n; j++) {
            int x = nums[j];
            var next = new List<int[]>();
            foreach (var gr in groups) {
                int a = gr[0] & x, g = Gcd(gr[1], x);
                int last = next.Count - 1;
                if (last >= 0 && next[last][0] == a && next[last][1] == g) next[last][3] = gr[3];
                else next.Add(new[] { a, g, gr[2], gr[3] });
            }
            int tail = next.Count - 1;
            if (tail >= 0 && next[tail][0] == x && next[tail][1] == x) next[tail][3] = j;
            else next.Add(new[] { x, x, j, j });
            groups = next;
            foreach (var gr in groups) {
                if (gr[0] == gr[1]) {
                    Add(b1, gr[2], 1);
                    Add(b1, gr[3] + 1, -1);
                    Add(b2, gr[2], gr[2]);
                    Add(b2, gr[3] + 1, -(gr[3] + 1));
                }
            }
            foreach (int k in byRight[j]) ans[k] = PrefixSum(j) - PrefixSum(queries[k][0] - 1);
        }
        return ans;
    }
}
