/*
Brute Force

class Solution {
public:
    string getPermutation(int n, int k) {
        string s;
        for (int i = 1; i <= n; i++) s += char('0' + i);
        for (int i = 1; i < k; i++) next_permutation(s.begin(), s.end());
        return s;
    }
};
*/

/*
Better Approach

class Solution {
public:
    int count;
    string ans;

    bool dfs(int n, int k, string& cur, vector<bool>& used) {
        if (cur.size() == n) {
            if (++count == k) {
                ans = cur;
                return true;
            }
            return false;
        }
        for (int d = 1; d <= n; d++) {
            if (used[d]) continue;
            used[d] = true;
            cur.push_back('0' + d);
            if (dfs(n, k, cur, used)) return true;
            cur.pop_back();
            used[d] = false;
        }
        return false;
    }

    string getPermutation(int n, int k) {
        count = 0;
        string cur;
        vector<bool> used(n + 1, false);
        dfs(n, k, cur, used);
        return ans;
    }
};
*/

class Solution {
public:
    string getPermutation(int n, int k) {
        vector<int> fact(n + 1, 1);
        for (int i = 1; i <= n; i++) fact[i] = fact[i - 1] * i;
        vector<char> digits;
        for (int i = 1; i <= n; i++) digits.push_back('0' + i);
        k--;
        string ans;
        for (int i = n; i >= 1; i--) {
            int idx = k / fact[i - 1];
            k %= fact[i - 1];
            ans += digits[idx];
            digits.erase(digits.begin() + idx);
        }
        return ans;
    }
};
