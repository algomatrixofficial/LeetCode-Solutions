/*
Brute Force

class Solution {
    public long findPermutationDifference(String s, String t) {
        int n = s.length();
        boolean[] used = new boolean[n];
        long total = 0;
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                if (!used[j] && t.charAt(j) == s.charAt(i)) {
                    used[j] = true;
                    total += Math.abs(i - j);
                    break;
                }
            }
        }
        return total;
    }
}
*/

class Solution {
    public long findPermutationDifference(String s, String t) {
        int n = s.length();
        int[] cnt = new int[27];
        for (int j = 0; j < n; j++) cnt[t.charAt(j) - 'a' + 1]++;
        for (int c = 0; c < 26; c++) cnt[c + 1] += cnt[c];
        int[] pos = new int[n];
        int[] fill = cnt.clone();
        for (int j = 0; j < n; j++) pos[fill[t.charAt(j) - 'a']++] = j;
        int[] ptr = cnt.clone();
        long total = 0;
        for (int i = 0; i < n; i++) {
            int c = s.charAt(i) - 'a';
            total += Math.abs(i - pos[ptr[c]++]);
        }
        return total;
    }
}
