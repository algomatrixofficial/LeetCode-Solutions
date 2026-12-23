/*
Brute Force

class Solution {
    long go(int[][] ev, int[][] tc, int[] dc, int i, int s, int run) {
        if (i == ev.length) return 0;
        long best = Long.MIN_VALUE;
        for (int c = 0; c < 3; c++) {
            long pen = c == s ? (long) dc[c] * run : tc[s][c];
            best = Math.max(best, ev[i][c] - pen + go(ev, tc, dc, i + 1, c, c == s ? run + 1 : 1));
        }
        return best;
    }

    public long maxScore(int[][] events, int[][] transitionCost, int[] decay) {
        long best = Long.MIN_VALUE;
        for (int s = 0; s < 3; s++) best = Math.max(best, events[0][s] + go(events, transitionCost, decay, 1, s, 1));
        return best;
    }
}
*/

class Solution {
    public long maxScore(int[][] events, int[][] transitionCost, int[] decay) {
        int n = events.length;
        long[][] best = new long[3][n + 2];
        for (int s = 0; s < 3; s++) best[s][1] = events[0][s];
        for (int i = 1; i < n; i++) {
            long[] mx = new long[3];
            for (int p = 0; p < 3; p++) {
                mx[p] = Long.MIN_VALUE;
                for (int k = 1; k <= i; k++) mx[p] = Math.max(mx[p], best[p][k]);
            }
            for (int s = 0; s < 3; s++) {
                for (int k = i; k >= 1; k--) best[s][k + 1] = best[s][k] - (long) decay[s] * k + events[i][s];
                long sw = Long.MIN_VALUE;
                for (int p = 0; p < 3; p++)
                    if (p != s) sw = Math.max(sw, mx[p] - transitionCost[p][s]);
                best[s][1] = sw + events[i][s];
            }
        }
        long ans = Long.MIN_VALUE;
        for (int s = 0; s < 3; s++)
            for (int k = 1; k <= n; k++) ans = Math.max(ans, best[s][k]);
        return ans;
    }
}
