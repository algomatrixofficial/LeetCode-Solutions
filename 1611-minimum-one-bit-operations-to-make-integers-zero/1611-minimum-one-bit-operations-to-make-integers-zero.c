/*
Brute Force

int minimumOneBitOperations(int n) {
    if (n == 0) return 0;
    int limit = 1;
    while (limit <= n) limit <<= 1;
    int* dist = malloc(sizeof(int) * limit);
    int* q = malloc(sizeof(int) * limit);
    for (int i = 0; i < limit; i++) dist[i] = -1;
    int head = 0, tail = 0, ans = -1;
    dist[0] = 0;
    q[tail++] = 0;
    while (head < tail) {
        int x = q[head++];
        if (x == n) {
            ans = dist[x];
            break;
        }
        int low = x & -x;
        int next[2] = {x ^ 1, -1};
        if (low && (low << 1) < limit) next[1] = x ^ (low << 1);
        for (int t = 0; t < 2; t++) {
            int y = next[t];
            if (y >= 0 && dist[y] == -1) {
                dist[y] = dist[x] + 1;
                q[tail++] = y;
            }
        }
    }
    free(dist);
    free(q);
    return ans;
}
*/

/*
Better Approach

int minimumOneBitOperations(int n) {
    if (n == 0) return 0;
    int b = 31 - __builtin_clz(n);
    return ((1 << (b + 1)) - 1) - minimumOneBitOperations(n ^ (1 << b));
}
*/

int minimumOneBitOperations(int n) {
    int ans = 0;
    while (n) {
        ans ^= n;
        n >>= 1;
    }
    return ans;
}
