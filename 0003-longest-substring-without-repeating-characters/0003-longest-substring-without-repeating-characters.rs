/*
Brute Force

use std::collections::HashSet;

impl Solution {
    pub fn length_of_longest_substring(s: String) -> i32 {
        let b = s.as_bytes();
        let mut longest = 0;
        for left in 0..b.len() {
            let mut seen = HashSet::new();
            for right in left..b.len() {
                if seen.contains(&b[right]) { break; }
                seen.insert(b[right]);
                longest = longest.max(right - left + 1);
            }
        }
        longest as i32
    }
}
*/

/*
Better Approach

use std::collections::HashSet;

impl Solution {
    pub fn length_of_longest_substring(s: String) -> i32 {
        let b = s.as_bytes();
        let mut seen = HashSet::new();
        let (mut left, mut longest) = (0, 0);
        for right in 0..b.len() {
            while seen.contains(&b[right]) {
                seen.remove(&b[left]);
                left += 1;
            }
            seen.insert(b[right]);
            longest = longest.max(right - left + 1);
        }
        longest as i32
    }
}
*/

impl Solution {
    pub fn length_of_longest_substring(s: String) -> i32 {
        let b = s.as_bytes();
        let mut last = [-1i32; 128];
        let (mut left, mut longest) = (0i32, 0i32);
        for right in 0..b.len() {
            let c = b[right] as usize;
            if last[c] >= left { left = last[c] + 1; }
            last[c] = right as i32;
            longest = longest.max(right as i32 - left + 1);
        }
        longest
    }
}
