/*
Brute Force

long long goScore(int** ev, int n, int** tc, int* dc, int i, int s, int run) {
    if (i == n) return 0;
    long long best = (-9000000000000000000LL);
    for (int c = 0; c < 3; c++) {
        long long pen = c == s ? (long long)dc[c] * run : tc[s][c];
        long long v = ev[i][c] - pen + goScore(ev, n, tc, dc, i + 1, c, c == s ? run + 1 : 1);
        if (v > best) best = v;
    }
    return best;
}

long long maxScore(int** events, int eventsSize, int* eventsColSize, int** transitionCost, int transitionCostSize, int* transitionCostColSize, int* decay, int decaySize) {
    long long best = (-9000000000000000000LL);
    for (int s = 0; s < 3; s++) {
        long long v = events[0][s] + goScore(events, eventsSize, transitionCost, decay, 1, s, 1);
        if (v > best) best = v;
    }
    return best;
}
*/

long long maxScore(int** events, int eventsSize, int* eventsColSize, int** transitionCost, int transitionCostSize, int* transitionCostColSize, int* decay, int decaySize) {
    int n = eventsSize;
    long long* best[3];
    for (int s = 0; s < 3; s++) {
        best[s] = malloc((n + 2) * sizeof(long long));
        best[s][1] = events[0][s];
    }
    for (int i = 1; i < n; i++) {
        long long mx[3];
        for (int p = 0; p < 3; p++) {
            mx[p] = (-9000000000000000000LL);
            for (int k = 1; k <= i; k++) if (best[p][k] > mx[p]) mx[p] = best[p][k];
        }
        for (int s = 0; s < 3; s++) {
            for (int k = i; k >= 1; k--) best[s][k + 1] = best[s][k] - (long long)decay[s] * k + events[i][s];
            long long sw = (-9000000000000000000LL);
            for (int p = 0; p < 3; p++)
                if (p != s && mx[p] - transitionCost[p][s] > sw) sw = mx[p] - transitionCost[p][s];
            best[s][1] = sw + events[i][s];
        }
    }
    long long ans = (-9000000000000000000LL);
    for (int s = 0; s < 3; s++) {
        for (int k = 1; k <= n; k++) if (best[s][k] > ans) ans = best[s][k];
        free(best[s]);
    }
    return ans;
}
