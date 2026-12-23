/*
Brute Force

char findKthBit(int n, int k) {
    int len = (1 << n) - 1;
    char* s = malloc(len + 1);
    s[0] = '0';
    int cur = 1;
    for (int i = 2; i <= n; i++) {
        s[cur] = '1';
        for (int j = 0; j < cur; j++) s[cur + 1 + j] = s[cur - 1 - j] == '0' ? '1' : '0';
        cur = 2 * cur + 1;
    }
    char ans = s[k - 1];
    free(s);
    return ans;
}
*/

/*
Better Approach

char findKthBit(int n, int k) {
    if (n == 1) return '0';
    int mid = 1 << (n - 1);
    if (k == mid) return '1';
    if (k < mid) return findKthBit(n - 1, k);
    return findKthBit(n - 1, 2 * mid - k) == '0' ? '1' : '0';
}
*/

char findKthBit(int n, int k) {
    if (k & 1) return '0' + ((k >> 1) & 1);
    int odd = k / (k & -k);
    return '0' + (1 - ((odd >> 1) & 1));
}
