/*
Brute Force

impl Solution {
    pub fn get_permutation(n: i32, k: i32) -> String {
        let n = n as usize;
        let mut s: Vec<u8> = (1..=n as u8).map(|d| b'0' + d).collect();
        for _ in 1..k {
            let mut i = n - 2;
            while s[i] >= s[i + 1] {
                i -= 1;
            }
            let mut j = n - 1;
            while s[j] <= s[i] {
                j -= 1;
            }
            s.swap(i, j);
            s[i + 1..].reverse();
        }
        String::from_utf8(s).unwrap()
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn get_permutation(n: i32, k: i32) -> String {
        fn dfs(n: usize, k: i32, count: &mut i32, cur: &mut Vec<u8>, used: &mut Vec<bool>) -> bool {
            if cur.len() == n {
                *count += 1;
                return *count == k;
            }
            for d in 1..=n {
                if used[d] {
                    continue;
                }
                used[d] = true;
                cur.push(b'0' + d as u8);
                if dfs(n, k, count, cur, used) {
                    return true;
                }
                cur.pop();
                used[d] = false;
            }
            false
        }
        let n = n as usize;
        let mut cur = Vec::new();
        let mut used = vec![false; n + 1];
        let mut count = 0;
        dfs(n, k, &mut count, &mut cur, &mut used);
        String::from_utf8(cur).unwrap()
    }
}
*/

impl Solution {
    pub fn get_permutation(n: i32, k: i32) -> String {
        let n = n as usize;
        let mut fact = vec![1usize; n + 1];
        for i in 1..=n {
            fact[i] = fact[i - 1] * i;
        }
        let mut digits: Vec<u8> = (1..=n as u8).map(|d| b'0' + d).collect();
        let mut r = (k - 1) as usize;
        let mut ans = Vec::new();
        for i in (1..=n).rev() {
            let idx = r / fact[i - 1];
            r %= fact[i - 1];
            ans.push(digits.remove(idx));
        }
        String::from_utf8(ans).unwrap()
    }
}
