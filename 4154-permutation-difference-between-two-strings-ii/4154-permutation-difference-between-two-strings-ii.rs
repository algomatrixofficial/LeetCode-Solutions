/*
Brute Force

impl Solution {
    pub fn find_permutation_difference(s: String, t: String) -> i64 {
        let (a, b) = (s.as_bytes(), t.as_bytes());
        let n = a.len();
        let mut used = vec![false; n];
        let mut total = 0i64;
        for i in 0..n {
            for j in 0..n {
                if !used[j] && b[j] == a[i] {
                    used[j] = true;
                    total += (i as i64 - j as i64).abs();
                    break;
                }
            }
        }
        total
    }
}
*/

impl Solution {
    pub fn find_permutation_difference(s: String, t: String) -> i64 {
        let (a, b) = (s.as_bytes(), t.as_bytes());
        let n = a.len();
        let mut pos: Vec<Vec<usize>> = vec![Vec::new(); 26];
        for j in 0..n {
            pos[(b[j] - b'a') as usize].push(j);
        }
        let mut ptr = vec![0usize; 26];
        let mut total = 0i64;
        for i in 0..n {
            let c = (a[i] - b'a') as usize;
            let j = pos[c][ptr[c]];
            ptr[c] += 1;
            total += (i as i64 - j as i64).abs();
        }
        total
    }
}
