/*
Brute Force

class Solution {
public:
    int minimumOneBitOperations(int n) {
        if (n == 0) return 0;
        int limit = 1;
        while (limit <= n) limit <<= 1;
        vector<int> dist(limit, -1);
        queue<int> q;
        dist[0] = 0;
        q.push(0);
        while (!q.empty()) {
            int x = q.front();
            q.pop();
            if (x == n) return dist[x];
            vector<int> next = {x ^ 1};
            int low = x & -x;
            if (low && (low << 1) < limit) next.push_back(x ^ (low << 1));
            for (int y : next) {
                if (dist[y] == -1) {
                    dist[y] = dist[x] + 1;
                    q.push(y);
                }
            }
        }
        return dist[n];
    }
};
*/

/*
Better Approach

class Solution {
public:
    int minimumOneBitOperations(int n) {
        if (n == 0) return 0;
        int b = 31 - __builtin_clz(n);
        return ((1 << (b + 1)) - 1) - minimumOneBitOperations(n ^ (1 << b));
    }
};
*/

class Solution {
public:
    int minimumOneBitOperations(int n) {
        int ans = 0;
        while (n) {
            ans ^= n;
            n >>= 1;
        }
        return ans;
    }
};
