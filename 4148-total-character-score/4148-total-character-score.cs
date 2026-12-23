/*
Brute Force

public class Solution {
    public int CalculateScore(string word, string chars, int[] limits) {
        int score = 0;
        for (int i = 0; i < chars.Length; i++) {
            int used = 0;
            foreach (char c in word)
                if (c == chars[i] && used < limits[i]) {
                    used++;
                    score++;
                }
        }
        return score;
    }
}
*/

public class Solution {
    public int CalculateScore(string word, string chars, int[] limits) {
        int[] cnt = new int[26];
        foreach (char c in word) cnt[c - 'a']++;
        int score = 0;
        for (int i = 0; i < chars.Length; i++) score += Math.Min(cnt[chars[i] - 'a'], limits[i]);
        return score;
    }
}
