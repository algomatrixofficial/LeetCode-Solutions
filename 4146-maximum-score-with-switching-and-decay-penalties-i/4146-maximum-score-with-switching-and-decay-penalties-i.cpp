/*
Brute Force

class Solution {
    long long go(vector<vector<int>>& ev, vector<vector<int>>& tc, vector<int>& dc, int i, int s, int run) {
        if (i == ev.size()) return 0;
        long long best = LLONG_MIN;
        for (int c = 0; c < 3; c++) {
            long long pen = c == s ? (long long)dc[c] * run : tc[s][c];
            best = max(best, ev[i][c] - pen + go(ev, tc, dc, i + 1, c, c == s ? run + 1 : 1));
        }
        return best;
    }
public:
    long long maxScore(vector<vector<int>>& events, vector<vector<int>>& transitionCost, vector<int>& decay) {
        long long best = LLONG_MIN;
        for (int s = 0; s < 3; s++) best = max(best, events[0][s] + go(events, transitionCost, decay, 1, s, 1));
        return best;
    }
};
*/

class Solution {
public:
    long long maxScore(vector<vector<int>>& events, vector<vector<int>>& transitionCost, vector<int>& decay) {
        int n = events.size();
        vector<vector<long long>> best(3, vector<long long>(n + 2, LLONG_MIN));
        for (int s = 0; s < 3; s++) best[s][1] = events[0][s];
        for (int i = 1; i < n; i++) {
            long long mx[3];
            for (int p = 0; p < 3; p++) mx[p] = *max_element(best[p].begin() + 1, best[p].begin() + i + 1);
            for (int s = 0; s < 3; s++) {
                for (int k = i; k >= 1; k--) best[s][k + 1] = best[s][k] - (long long)decay[s] * k + events[i][s];
                long long sw = LLONG_MIN;
                for (int p = 0; p < 3; p++)
                    if (p != s) sw = max(sw, mx[p] - transitionCost[p][s]);
                best[s][1] = sw + events[i][s];
            }
        }
        long long ans = LLONG_MIN;
        for (int s = 0; s < 3; s++) ans = max(ans, *max_element(best[s].begin() + 1, best[s].begin() + n + 1));
        return ans;
    }
};
