/*
Brute Force

public class Solution {
    public int MinimumOneBitOperations(int n) {
        if (n == 0) return 0;
        int limit = 1;
        while (limit <= n) limit <<= 1;
        int[] dist = new int[limit];
        Array.Fill(dist, -1);
        var q = new Queue<int>();
        dist[0] = 0;
        q.Enqueue(0);
        while (q.Count > 0) {
            int x = q.Dequeue();
            if (x == n) return dist[x];
            int low = x & -x;
            var next = new List<int> { x ^ 1 };
            if (low != 0 && (low << 1) < limit) next.Add(x ^ (low << 1));
            foreach (int y in next) {
                if (dist[y] == -1) {
                    dist[y] = dist[x] + 1;
                    q.Enqueue(y);
                }
            }
        }
        return dist[n];
    }
}
*/

/*
Better Approach

public class Solution {
    public int MinimumOneBitOperations(int n) {
        if (n == 0) return 0;
        int b = 0;
        while ((n >> (b + 1)) != 0) b++;
        return ((1 << (b + 1)) - 1) - MinimumOneBitOperations(n ^ (1 << b));
    }
}
*/

public class Solution {
    public int MinimumOneBitOperations(int n) {
        int ans = 0;
        while (n != 0) {
            ans ^= n;
            n >>= 1;
        }
        return ans;
    }
}
