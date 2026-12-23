/*
Brute Force

impl Solution {
    pub fn transpose(matrix: Vec<Vec<i32>>) -> Vec<Vec<i32>> {
        let (m, n) = (matrix.len(), matrix[0].len());
        let mut res = Vec::new();
        for col in 0..n {
            let mut row = Vec::new();
            for i in 0..m {
                for j in 0..n {
                    if j == col {
                        row.push(matrix[i][j]);
                    }
                }
            }
            res.push(row);
        }
        res
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn transpose(matrix: Vec<Vec<i32>>) -> Vec<Vec<i32>> {
        let (m, n) = (matrix.len(), matrix[0].len());
        (0..n).map(|j| (0..m).map(|i| matrix[i][j]).collect()).collect()
    }
}
*/

impl Solution {
    pub fn transpose(matrix: Vec<Vec<i32>>) -> Vec<Vec<i32>> {
        let (m, n) = (matrix.len(), matrix[0].len());
        let mut res = vec![vec![0; m]; n];
        for i in 0..m {
            for j in 0..n {
                res[j][i] = matrix[i][j];
            }
        }
        res
    }
}
