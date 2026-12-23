/*
Brute Force

class Solution {
    public int calculateScore(String word, String chars, int[] limits) {
        int score = 0;
        for (int i = 0; i < chars.length(); i++) {
            int used = 0;
            for (char c : word.toCharArray())
                if (c == chars.charAt(i) && used < limits[i]) {
                    used++;
                    score++;
                }
        }
        return score;
    }
}
*/

class Solution {
    public int calculateScore(String word, String chars, int[] limits) {
        int[] cnt = new int[26];
        for (char c : word.toCharArray()) cnt[c - 'a']++;
        int score = 0;
        for (int i = 0; i < chars.length(); i++) score += Math.min(cnt[chars.charAt(i) - 'a'], limits[i]);
        return score;
    }
}
