/*
Brute Force

public class Solution {
    public int MinOperations(int[] nums) {
        int[] a = (int[])nums.Clone();
        int n = a.Length, ops = 0;
        while (true) {
            int i = 0;
            while (i < n / 2 && a[i] == a[n - 1 - i]) i++;
            if (i == n / 2) return ops;
            int x = a[i], y = a[n - 1 - i];
            for (int j = 0; j < n; j++) if (a[j] == x) a[j] = y;
            ops++;
        }
    }
}
*/

/*
Better Approach

public class Solution {
    public int MinOperations(int[] nums) {
        int n = nums.Length;
        var adj = new Dictionary<int, List<int>>();
        for (int i = 0; i < n / 2; i++) {
            int x = nums[i], y = nums[n - 1 - i];
            if (x == y) continue;
            if (!adj.ContainsKey(x)) adj[x] = new List<int>();
            if (!adj.ContainsKey(y)) adj[y] = new List<int>();
            adj[x].Add(y);
            adj[y].Add(x);
        }
        var seen = new HashSet<int>();
        int ops = 0;
        foreach (int start in adj.Keys) {
            if (!seen.Add(start)) continue;
            var stack = new Stack<int>();
            stack.Push(start);
            int size = 0;
            while (stack.Count > 0) {
                int v = stack.Pop();
                size++;
                foreach (int w in adj[v])
                    if (seen.Add(w)) stack.Push(w);
            }
            ops += size - 1;
        }
        return ops;
    }
}
*/

public class Solution {
    Dictionary<int, int> parent = new Dictionary<int, int>();

    int Find(int x) {
        if (!parent.ContainsKey(x)) parent[x] = x;
        while (parent[x] != x) {
            parent[x] = parent[parent[x]];
            x = parent[x];
        }
        return x;
    }

    public int MinOperations(int[] nums) {
        int n = nums.Length, ops = 0;
        for (int i = 0; i < n / 2; i++) {
            int a = Find(nums[i]), b = Find(nums[n - 1 - i]);
            if (a != b) {
                parent[a] = b;
                ops++;
            }
        }
        return ops;
    }
}
