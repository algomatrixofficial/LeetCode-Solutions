/*
Brute Force

class Solution {
public:
    long long findPermutationDifference(string s, string t) {
        int n = s.size();
        vector<bool> used(n, false);
        long long total = 0;
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                if (!used[j] && t[j] == s[i]) {
                    used[j] = true;
                    total += abs(i - j);
                    break;
                }
            }
        }
        return total;
    }
};
*/

class Solution {
public:
    long long findPermutationDifference(string s, string t) {
        int n = s.size();
        vector<vector<int>> pos(26);
        for (int j = 0; j < n; j++) pos[t[j] - 'a'].push_back(j);
        vector<int> ptr(26, 0);
        long long total = 0;
        for (int i = 0; i < n; i++) {
            int c = s[i] - 'a';
            total += abs(i - pos[c][ptr[c]++]);
        }
        return total;
    }
};
