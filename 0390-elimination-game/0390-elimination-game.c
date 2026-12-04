/*
Brute Force

int lastRemaining(int n) {
    int* v = malloc(sizeof(int) * n);
    int size = n;
    for (int i = 0; i < n; i++) v[i] = i + 1;
    bool left = true;
    while (size > 1) {
        int k = 0;
        if (left) {
            for (int i = 1; i < size; i += 2) v[k++] = v[i];
        } else {
            int start = size % 2 == 0 ? 0 : 1;
            for (int i = start; i < size; i += 2) v[k++] = v[i];
        }
        size = k;
        left = !left;
    }
    int ans = v[0];
    free(v);
    return ans;
}
*/

/*
Better Approach

int lastRemaining(int n) {
    if (n == 1) return 1;
    return 2 * (n / 2 + 1 - lastRemaining(n / 2));
}
*/

int lastRemaining(int n) {
    int head = 1, step = 1, remaining = n;
    bool left = true;
    while (remaining > 1) {
        if (left || remaining % 2 == 1) head += step;
        remaining /= 2;
        step *= 2;
        left = !left;
    }
    return head;
}
