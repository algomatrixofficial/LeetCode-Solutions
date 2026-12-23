/*
Brute Force

class Solution {
public:
    int calculateScore(string word, string chars, vector<int>& limits) {
        int score = 0;
        for (int i = 0; i < chars.size(); i++) {
            int used = 0;
            for (char c : word)
                if (c == chars[i] && used < limits[i]) {
                    used++;
                    score++;
                }
        }
        return score;
    }
};
*/

class Solution {
public:
    int calculateScore(string word, string chars, vector<int>& limits) {
        int cnt[26] = {0};
        for (char c : word) cnt[c - 'a']++;
        int score = 0;
        for (int i = 0; i < chars.size(); i++) score += min(cnt[chars[i] - 'a'], limits[i]);
        return score;
    }
};
