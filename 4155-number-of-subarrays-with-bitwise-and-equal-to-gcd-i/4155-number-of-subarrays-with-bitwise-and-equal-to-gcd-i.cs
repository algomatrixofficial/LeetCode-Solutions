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

    public long CountSubarrays(int[] nums) {
        int n = nums.Length;
        long count = 0;
        for (int i = 0; i < n; i++) {
            int a = nums[i], g = nums[i];
            for (int j = i; j < n; j++) {
                a &= nums[j];
                g = Gcd(g, nums[j]);
                if (a == g) count++;
            }
        }
        return count;
    }
}
*/

public class Solution {
    int Gcd(int a, int b) {
        while (b != 0) {
            int t = a % b;
            a = b;
            b = t;
        }
        return a;
    }

    public long CountSubarrays(int[] nums) {
        var groups = new List<int[]>();
        long count = 0;
        for (int j = 0; j < nums.Length; j++) {
            int x = nums[j];
            var next = new List<int[]>();
            foreach (var gr in groups) {
                int a = gr[0] & x, g = Gcd(gr[1], x);
                if (next.Count > 0 && next[next.Count - 1][0] == a && next[next.Count - 1][1] == g) next[next.Count - 1][3] = gr[3];
                else next.Add(new[] { a, g, gr[2], gr[3] });
            }
            if (next.Count > 0 && next[next.Count - 1][0] == x && next[next.Count - 1][1] == x) next[next.Count - 1][3] = j;
            else next.Add(new[] { x, x, j, j });
            groups = next;
            foreach (var gr in groups)
                if (gr[0] == gr[1]) count += gr[3] - gr[2] + 1;
        }
        return count;
    }
}
