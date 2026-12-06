/*
Brute Force

public class Solution {
    int[] order;
    bool[] used;

    bool Build(int[] nums, int pos, long sum, long k) {
        if (pos == nums.Length) return true;
        for (int i = 0; i < nums.Length; i++) {
            if (used[i] || sum + nums[i] == k) continue;
            used[i] = true;
            order[pos] = nums[i];
            if (Build(nums, pos + 1, sum + nums[i], k)) return true;
            used[i] = false;
        }
        return false;
    }

    public int[] RearrangeArray(int[] nums, long k) {
        order = new int[nums.Length];
        used = new bool[nums.Length];
        return Build(nums, 0, 0, k) ? order : new int[0];
    }
}
*/

/*
Better Approach

public class Solution {
    bool Valid(int[] a, long k) {
        long sum = 0;
        foreach (int x in a) {
            sum += x;
            if (sum == k) return false;
        }
        return true;
    }

    public int[] RearrangeArray(int[] nums, long k) {
        int[] a = (int[])nums.Clone();
        Array.Sort(a);
        if (Valid(a, k)) return a;
        int n = a.Length;
        for (int i = 0; i < n; i++)
            for (int j = i + 1; j < n; j++) {
                { int t = a[i]; a[i] = a[j]; a[j] = t; }
                if (Valid(a, k)) return a;
                { int t = a[i]; a[i] = a[j]; a[j] = t; }
            }
        for (int j = 0; j < n; j++) {
            var b = new List<int>();
            for (int t = 0; t < n; t++) if (t != j) b.Add(a[t]);
            b.Add(a[j]);
            if (Valid(b.ToArray(), k)) return b.ToArray();
        }
        return new int[0];
    }
}
*/

public class Solution {
    public int[] RearrangeArray(int[] nums, long k) {
        int[] a = (int[])nums.Clone();
        Array.Sort(a);
        int n = a.Length;
        long sum = 0;
        foreach (int x in a) sum += x;
        if (sum == k) return new int[0];
        sum = 0;
        for (int i = 0; i < n; i++) {
            sum += a[i];
            if (sum > k) break;
            if (sum < k) continue;
            for (int j = i + 1; j < n; j++)
                if (a[j] != a[i]) {
                    { int t = a[i]; a[i] = a[j]; a[j] = t; }
                    return a;
                }
            for (int j = 0; j < i; j++)
                if (a[j] != a[i]) {
                    int v = a[j];
                    Array.Copy(a, j + 1, a, j, n - j - 1);
                    a[n - 1] = v;
                    return a;
                }
            return new int[0];
        }
        return a;
    }
}
