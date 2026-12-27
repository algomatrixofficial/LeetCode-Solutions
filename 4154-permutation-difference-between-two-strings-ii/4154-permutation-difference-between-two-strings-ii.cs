/*
Brute Force

public class Solution {
    public long FindPermutationDifference(string s, string t) {
        int n = s.Length;
        bool[] used = new bool[n];
        long total = 0;
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                if (!used[j] && t[j] == s[i]) {
                    used[j] = true;
                    total += Math.Abs(i - j);
                    break;
                }
            }
        }
        return total;
    }
}
*/

public class Solution {
    public long FindPermutationDifference(string s, string t) {
        int n = s.Length;
        int[] cnt = new int[27];
        for (int j = 0; j < n; j++) cnt[t[j] - 'a' + 1]++;
        for (int c = 0; c < 26; c++) cnt[c + 1] += cnt[c];
        int[] pos = new int[n];
        int[] fill = (int[])cnt.Clone();
        for (int j = 0; j < n; j++) pos[fill[t[j] - 'a']++] = j;
        int[] ptr = (int[])cnt.Clone();
        long total = 0;
        for (int i = 0; i < n; i++) total += Math.Abs(i - pos[ptr[s[i] - 'a']++]);
        return total;
    }
}
