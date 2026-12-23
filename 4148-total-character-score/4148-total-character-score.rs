/*
Brute Force

impl Solution {
    pub fn calculate_score(word: String, chars: String, limits: Vec<i32>) -> i32 {
        let mut score = 0;
        for (i, ch) in chars.chars().enumerate() {
            let mut used = 0;
            for c in word.chars() {
                if c == ch && used < limits[i] {
                    used += 1;
                    score += 1;
                }
            }
        }
        score
    }
}
*/

impl Solution {
    pub fn calculate_score(word: String, chars: String, limits: Vec<i32>) -> i32 {
        let mut cnt = [0i32; 26];
        for b in word.bytes() { cnt[(b - b'a') as usize] += 1; }
        chars.bytes().enumerate().map(|(i, b)| cnt[(b - b'a') as usize].min(limits[i])).sum()
    }
}
