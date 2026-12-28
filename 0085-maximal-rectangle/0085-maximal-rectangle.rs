/*
Brute Force

impl Solution {
    pub fn maximal_rectangle(matrix: Vec<Vec<char>>) -> i32 {
        let (m, n) = (matrix.len(), matrix[0].len());
        let mut best = 0;
        for r1 in 0..m { for c1 in 0..n { for r2 in r1..m { for c2 in c1..n {
            let ok = (r1..=r2).all(|r| (c1..=c2).all(|c| matrix[r][c] == '1'));
            if ok { best = best.max(((r2 - r1 + 1) * (c2 - c1 + 1)) as i32); }
        } } } }
        best
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn maximal_rectangle(matrix: Vec<Vec<char>>) -> i32 {
        let (m, n) = (matrix.len(), matrix[0].len());
        let mut width = vec![vec![0i32; n]; m];
        for r in 0..m {
            for c in 0..n {
                if matrix[r][c] == '1' {
                    width[r][c] = if c > 0 { width[r][c - 1] } else { 0 } + 1;
                }
            }
        }
        let mut best = 0;
        for r in 0..m {
            for c in 0..n {
                let mut w = i32::MAX;
                let mut k = r as i32;
                while k >= 0 && width[k as usize][c] > 0 {
                    w = w.min(width[k as usize][c]);
                    best = best.max(w * (r as i32 - k + 1));
                    k -= 1;
                }
            }
        }
        best
    }
}
*/

impl Solution {
    pub fn maximal_rectangle(matrix: Vec<Vec<char>>) -> i32 {
        let n = matrix[0].len();
        let mut h = vec![0i32; n + 1];
        let mut best = 0;
        for row in &matrix {
            for c in 0..n {
                h[c] = if row[c] == '1' { h[c] + 1 } else { 0 };
            }
            let mut st: Vec<usize> = Vec::new();
            for i in 0..=n {
                while let Some(&t) = st.last() {
                    if h[t] < h[i] { break; }
                    st.pop();
                    let left = st.last().map(|&l| l as i32).unwrap_or(-1);
                    best = best.max(h[t] * (i as i32 - left - 1));
                }
                st.push(i);
            }
        }
        best
    }
}
