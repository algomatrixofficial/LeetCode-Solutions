/*
Brute Force

class Solution {
    public int minimumOneBitOperations(int n) {
        if (n == 0) return 0;
        int limit = 1;
        while (limit <= n) limit <<= 1;
        int[] dist = new int[limit];
        Arrays.fill(dist, -1);
        ArrayDeque<Integer> q = new ArrayDeque<>();
        dist[0] = 0;
        q.add(0);
        while (!q.isEmpty()) {
            int x = q.poll();
            if (x == n) return dist[x];
            int low = x & -x;
            int[] next = (low != 0 && (low << 1) < limit) ? new int[]{x ^ 1, x ^ (low << 1)} : new int[]{x ^ 1};
            for (int y : next) {
                if (dist[y] == -1) {
                    dist[y] = dist[x] + 1;
                    q.add(y);
                }
            }
        }
        return dist[n];
    }
}
*/

/*
Better Approach

class Solution {
    public int minimumOneBitOperations(int n) {
        if (n == 0) return 0;
        int b = 31 - Integer.numberOfLeadingZeros(n);
        return ((1 << (b + 1)) - 1) - minimumOneBitOperations(n ^ (1 << b));
    }
}
*/

class Solution {
    public int minimumOneBitOperations(int n) {
        int ans = 0;
        while (n != 0) {
            ans ^= n;
            n >>= 1;
        }
        return ans;
    }
}
