/*
Brute Force

public class Solution {
    public string GetPermutation(int n, int k) {
        char[] s = new char[n];
        for (int i = 0; i < n; i++) s[i] = (char) ('1' + i);
        for (int t = 1; t < k; t++) {
            int i = n - 2;
            while (i >= 0 && s[i] >= s[i + 1]) i--;
            int j = n - 1;
            while (s[j] <= s[i]) j--;
            (s[i], s[j]) = (s[j], s[i]);
            Array.Reverse(s, i + 1, n - i - 1);
        }
        return new string(s);
    }
}
*/

/*
Better Approach

public class Solution {
    int count = 0;
    string ans = "";

    bool Dfs(int n, int k, StringBuilder cur, bool[] used) {
        if (cur.Length == n) {
            if (++count == k) {
                ans = cur.ToString();
                return true;
            }
            return false;
        }
        for (int d = 1; d <= n; d++) {
            if (used[d]) continue;
            used[d] = true;
            cur.Append(d);
            if (Dfs(n, k, cur, used)) return true;
            cur.Length--;
            used[d] = false;
        }
        return false;
    }

    public string GetPermutation(int n, int k) {
        Dfs(n, k, new StringBuilder(), new bool[n + 1]);
        return ans;
    }
}
*/

public class Solution {
    public string GetPermutation(int n, int k) {
        int[] fact = new int[n + 1];
        fact[0] = 1;
        for (int i = 1; i <= n; i++) fact[i] = fact[i - 1] * i;
        var digits = new List<int>();
        for (int i = 1; i <= n; i++) digits.Add(i);
        k--;
        var sb = new StringBuilder();
        for (int i = n; i >= 1; i--) {
            int idx = k / fact[i - 1];
            k %= fact[i - 1];
            sb.Append(digits[idx]);
            digits.RemoveAt(idx);
        }
        return sb.ToString();
    }
}
