/*
Brute Force

impl Solution {
    pub fn search_matrix(matrix: Vec<Vec<i32>>, target: i32) -> bool {
        matrix.iter().any(|row| row.iter().any(|&v| v == target))
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn search_matrix(matrix: Vec<Vec<i32>>, target: i32) -> bool {
        matrix.iter().any(|row| row.binary_search(&target).is_ok())
    }
}
*/

impl Solution {
    pub fn search_matrix(matrix: Vec<Vec<i32>>, target: i32) -> bool {
        let (mut r, mut c) = (0usize, matrix[0].len() as i32 - 1);
        while r < matrix.len() && c >= 0 {
            let v = matrix[r][c as usize];
            if v == target {
                return true;
            }
            if v > target {
                c -= 1;
            } else {
                r += 1;
            }
        }
        false
    }
}
