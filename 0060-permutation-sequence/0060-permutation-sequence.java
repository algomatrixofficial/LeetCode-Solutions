/*
Brute Force

class Solution {
    public String getPermutation(int n, int k) {
        char[] s = new char[n];
        for (int i = 0; i < n; i++) s[i] = (char) ('1' + i);
        for (int t = 1; t < k; t++) {
            int i = n - 2;
            while (i >= 0 && s[i] >= s[i + 1]) i--;
            int j = n - 1;
            while (s[j] <= s[i]) j--;
            char c = s[i];
            s[i] = s[j];
            s[j] = c;
            for (int l = i + 1, r = n - 1; l < r; l++, r--) {
                c = s[l];
                s[l] = s[r];
                s[r] = c;
            }
        }
        return new String(s);
    }
}
*/

/*
Better Approach

class Solution {
    int count = 0;
    String ans = "";

    boolean dfs(int n, int k, StringBuilder cur, boolean[] used) {
        if (cur.length() == n) {
            if (++count == k) {
                ans = cur.toString();
                return true;
            }
            return false;
        }
        for (int d = 1; d <= n; d++) {
            if (used[d]) continue;
            used[d] = true;
            cur.append(d);
            if (dfs(n, k, cur, used)) return true;
            cur.deleteCharAt(cur.length() - 1);
            used[d] = false;
        }
        return false;
    }

    public String getPermutation(int n, int k) {
        dfs(n, k, new StringBuilder(), new boolean[n + 1]);
        return ans;
    }
}
*/

class Solution {
    public String getPermutation(int n, int k) {
        int[] fact = new int[n + 1];
        fact[0] = 1;
        for (int i = 1; i <= n; i++) fact[i] = fact[i - 1] * i;
        List<Integer> digits = new ArrayList<>();
        for (int i = 1; i <= n; i++) digits.add(i);
        k--;
        StringBuilder sb = new StringBuilder();
        for (int i = n; i >= 1; i--) {
            int idx = k / fact[i - 1];
            k %= fact[i - 1];
            sb.append(digits.remove(idx));
        }
        return sb.toString();
    }
}
