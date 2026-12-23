/*
Brute Force

public class Solution {
    long Go(int[][] ev, int[][] tc, int[] dc, int i, int s, int run) {
        if (i == ev.Length) return 0;
        long best = long.MinValue;
        for (int c = 0; c < 3; c++) {
            long pen = c == s ? (long)dc[c] * run : tc[s][c];
            best = Math.Max(best, ev[i][c] - pen + Go(ev, tc, dc, i + 1, c, c == s ? run + 1 : 1));
        }
        return best;
    }

    public long MaxScore(int[][] events, int[][] transitionCost, int[] decay) {
        long best = long.MinValue;
        for (int s = 0; s < 3; s++) best = Math.Max(best, events[0][s] + Go(events, transitionCost, decay, 1, s, 1));
        return best;
    }
}
*/

public class Solution {
    public long MaxScore(int[][] events, int[][] transitionCost, int[] decay) {
        int n = events.Length;
        long[][] best = new long[3][];
        for (int s = 0; s < 3; s++) {
            best[s] = new long[n + 2];
            best[s][1] = events[0][s];
        }
        for (int i = 1; i < n; i++) {
            long[] mx = new long[3];
            for (int p = 0; p < 3; p++) {
                mx[p] = long.MinValue;
                for (int k = 1; k <= i; k++) mx[p] = Math.Max(mx[p], best[p][k]);
            }
            for (int s = 0; s < 3; s++) {
                for (int k = i; k >= 1; k--) best[s][k + 1] = best[s][k] - (long)decay[s] * k + events[i][s];
                long sw = long.MinValue;
                for (int p = 0; p < 3; p++)
                    if (p != s) sw = Math.Max(sw, mx[p] - transitionCost[p][s]);
                best[s][1] = sw + events[i][s];
            }
        }
        long ans = long.MinValue;
        for (int s = 0; s < 3; s++)
            for (int k = 1; k <= n; k++) ans = Math.Max(ans, best[s][k]);
        return ans;
    }
}
