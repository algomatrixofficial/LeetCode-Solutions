/*
Brute Force

impl Solution {
    pub fn is_match(s: String, p: String) -> bool {
        fn go(s: &[u8], p: &[u8], i: usize, j: usize) -> bool {
            if j == p.len() {
                return i == s.len();
            }
            if p[j] == b'*' {
                return go(s, p, i, j + 1) || (i < s.len() && go(s, p, i + 1, j));
            }
            i < s.len() && (p[j] == b'?' || p[j] == s[i]) && go(s, p, i + 1, j + 1)
        }
        go(s.as_bytes(), p.as_bytes(), 0, 0)
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn is_match(s: String, p: String) -> bool {
        let (s, p) = (s.as_bytes(), p.as_bytes());
        let (m, n) = (s.len(), p.len());
        let mut dp = vec![vec![false; n + 1]; m + 1];
        dp[0][0] = true;
        for j in 1..=n {
            dp[0][j] = dp[0][j - 1] && p[j - 1] == b'*';
        }
        for i in 1..=m {
            for j in 1..=n {
                dp[i][j] = if p[j - 1] == b'*' {
                    dp[i][j - 1] || dp[i - 1][j]
                } else {
                    dp[i - 1][j - 1] && (p[j - 1] == b'?' || p[j - 1] == s[i - 1])
                };
            }
        }
        dp[m][n]
    }
}
*/

impl Solution {
    pub fn is_match(s: String, p: String) -> bool {
        let (s, p) = (s.as_bytes(), p.as_bytes());
        let (mut i, mut j, mut mark) = (0usize, 0usize, 0usize);
        let mut star: Option<usize> = None;
        while i < s.len() {
            if j < p.len() && (p[j] == b'?' || p[j] == s[i]) {
                i += 1;
                j += 1;
            } else if j < p.len() && p[j] == b'*' {
                star = Some(j);
                j += 1;
                mark = i;
            } else if let Some(st) = star {
                j = st + 1;
                mark += 1;
                i = mark;
            } else {
                return false;
            }
        }
        while j < p.len() && p[j] == b'*' {
            j += 1;
        }
        j == p.len()
    }
}
