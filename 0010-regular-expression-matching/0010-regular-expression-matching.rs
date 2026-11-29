/*
Brute Force

impl Solution {
    pub fn is_match(s: String, p: String) -> bool {
        fn go(s: &[u8], p: &[u8], i: usize, j: usize) -> bool {
            if j == p.len() {
                return i == s.len();
            }
            let first = i < s.len() && (p[j] == s[i] || p[j] == b'.');
            if j + 1 < p.len() && p[j + 1] == b'*' {
                return go(s, p, i, j + 2) || (first && go(s, p, i + 1, j));
            }
            first && go(s, p, i + 1, j + 1)
        }
        go(s.as_bytes(), p.as_bytes(), 0, 0)
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn is_match(s: String, p: String) -> bool {
        fn go(s: &[u8], p: &[u8], i: usize, j: usize, memo: &mut Vec<Vec<Option<bool>>>) -> bool {
            if let Some(v) = memo[i][j] {
                return v;
            }
            let ans = if j == p.len() {
                i == s.len()
            } else {
                let first = i < s.len() && (p[j] == s[i] || p[j] == b'.');
                if j + 1 < p.len() && p[j + 1] == b'*' {
                    go(s, p, i, j + 2, memo) || (first && go(s, p, i + 1, j, memo))
                } else {
                    first && go(s, p, i + 1, j + 1, memo)
                }
            };
            memo[i][j] = Some(ans);
            ans
        }
        let mut memo = vec![vec![None; p.len() + 1]; s.len() + 1];
        go(s.as_bytes(), p.as_bytes(), 0, 0, &mut memo)
    }
}
*/

impl Solution {
    pub fn is_match(s: String, p: String) -> bool {
        let s = s.as_bytes();
        let p = p.as_bytes();
        let (m, n) = (s.len(), p.len());
        let mut dp = vec![vec![false; n + 2]; m + 1];
        dp[m][n] = true;
        for i in (0..=m).rev() {
            for j in (0..n).rev() {
                let first = i < m && (p[j] == s[i] || p[j] == b'.');
                dp[i][j] = if j + 1 < n && p[j + 1] == b'*' {
                    dp[i][j + 2] || (first && dp[i + 1][j])
                } else {
                    first && dp[i + 1][j + 1]
                };
            }
        }
        dp[0][0]
    }
}
