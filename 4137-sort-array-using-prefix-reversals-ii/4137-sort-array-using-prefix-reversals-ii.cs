/*
Brute Force

public class Solution {
    int Flip(int s, int p) {
        int low = s & ((1 << (3 * p)) - 1), res = s ^ low;
        for (int i = 0; i < p; i++) res |= ((low >> (3 * i)) & 7) << (3 * (p - 1 - i));
        return res;
    }

    public int SortArray(int[] nums, int[] pre, int[] cost) {
        int n = nums.Length, start = 0, goal = 0;
        for (int i = 0; i < n; i++) {
            start |= nums[i] << (3 * i);
            goal |= i << (3 * i);
        }
        var states = new HashSet<int> { start };
        var frontier = new List<int> { start };
        while (frontier.Count > 0) {
            var nxt = new List<int>();
            foreach (int s in frontier)
                foreach (int p in pre) {
                    int t = Flip(s, p);
                    if (states.Add(t)) nxt.Add(t);
                }
            frontier = nxt;
        }
        if (!states.Contains(goal)) return -1;
        var dist = new Dictionary<int, long>();
        foreach (int s in states) dist[s] = long.MaxValue;
        dist[start] = 0;
        bool changed = true;
        while (changed) {
            changed = false;
            foreach (int s in states) {
                if (dist[s] == long.MaxValue) continue;
                for (int k = 0; k < pre.Length; k++) {
                    int t = Flip(s, pre[k]);
                    if (dist[s] + cost[k] < dist[t]) {
                        dist[t] = dist[s] + cost[k];
                        changed = true;
                    }
                }
            }
        }
        return (int)dist[goal];
    }
}
*/

/*
Better Approach

public class Solution {
    public int SortArray(int[] nums, int[] pre, int[] cost) {
        string goal = string.Join(",", nums.OrderBy(x => x));
        var dist = new Dictionary<string, long>();
        var pq = new SortedSet<(long, string)>();
        string start = string.Join(",", nums);
        dist[start] = 0;
        pq.Add((0, start));
        while (pq.Count > 0) {
            var (d, key) = pq.Min;
            pq.Remove(pq.Min);
            if (key == goal) return (int)d;
            if (d > dist[key]) continue;
            int[] s = key.Split(',').Select(int.Parse).ToArray();
            for (int k = 0; k < pre.Length; k++) {
                int[] t = (int[])s.Clone();
                Array.Reverse(t, 0, pre[k]);
                string tk = string.Join(",", t);
                if (!dist.ContainsKey(tk) || d + cost[k] < dist[tk]) {
                    dist[tk] = d + cost[k];
                    pq.Add((d + cost[k], tk));
                }
            }
        }
        return -1;
    }
}
*/

public class Solution {
    int Flip(int s, int p) {
        int low = s & ((1 << (3 * p)) - 1), res = s ^ low;
        for (int i = 0; i < p; i++) res |= ((low >> (3 * i)) & 7) << (3 * (p - 1 - i));
        return res;
    }

    public int SortArray(int[] nums, int[] pre, int[] cost) {
        int n = nums.Length, start = 0, goal = 0;
        for (int i = 0; i < n; i++) {
            start |= nums[i] << (3 * i);
            goal |= i << (3 * i);
        }
        var dist = new Dictionary<int, long> { [start] = 0 };
        var pq = new SortedSet<(long, int)> { (0, start) };
        while (pq.Count > 0) {
            var (d, s) = pq.Min;
            pq.Remove(pq.Min);
            if (s == goal) return (int)d;
            if (d > dist[s]) continue;
            for (int k = 0; k < pre.Length; k++) {
                int t = Flip(s, pre[k]);
                if (!dist.ContainsKey(t) || d + cost[k] < dist[t]) {
                    dist[t] = d + cost[k];
                    pq.Add((d + cost[k], t));
                }
            }
        }
        return -1;
    }
}
