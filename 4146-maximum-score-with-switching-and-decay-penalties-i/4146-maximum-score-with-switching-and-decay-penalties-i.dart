/*
Brute Force

class Solution {
  int go(List<List<int>> ev, List<List<int>> tc, List<int> dc, int i, int s, int run) {
    if (i == ev.length) return 0;
    int? best;
    for (int c = 0; c < 3; c++) {
      int pen = c == s ? dc[c] * run : tc[s][c];
      int v = ev[i][c] - pen + go(ev, tc, dc, i + 1, c, c == s ? run + 1 : 1);
      if (best == null || v > best) best = v;
    }
    return best!;
  }

  int maxScore(List<List<int>> events, List<List<int>> transitionCost, List<int> decay) {
    int? best;
    for (int s = 0; s < 3; s++) {
      int v = events[0][s] + go(events, transitionCost, decay, 1, s, 1);
      if (best == null || v > best) best = v;
    }
    return best!;
  }
}
*/

class Solution {
  int maxScore(List<List<int>> events, List<List<int>> transitionCost, List<int> decay) {
    int n = events.length;
    List<List<int>> best = List.generate(3, (_) => List.filled(n + 2, 0));
    for (int s = 0; s < 3; s++) best[s][1] = events[0][s];
    for (int i = 1; i < n; i++) {
      List<int> mx = List.filled(3, 0);
      for (int p = 0; p < 3; p++) {
        int m = best[p][1];
        for (int k = 2; k <= i; k++) if (best[p][k] > m) m = best[p][k];
        mx[p] = m;
      }
      for (int s = 0; s < 3; s++) {
        for (int k = i; k >= 1; k--) best[s][k + 1] = best[s][k] - decay[s] * k + events[i][s];
        int? sw;
        for (int p = 0; p < 3; p++) {
          if (p == s) continue;
          int v = mx[p] - transitionCost[p][s];
          if (sw == null || v > sw) sw = v;
        }
        best[s][1] = sw! + events[i][s];
      }
    }
    int ans = best[0][1];
    for (int s = 0; s < 3; s++)
      for (int k = 1; k <= n; k++) if (best[s][k] > ans) ans = best[s][k];
    return ans;
  }
}
