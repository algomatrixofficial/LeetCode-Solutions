/*
Brute Force

impl Solution {
    pub fn trap(height: Vec<i32>) -> i32 {
        let n = height.len();
        let mut total = 0;
        for i in 0..n {
            let left_max = *height[..=i].iter().max().unwrap();
            let right_max = *height[i..].iter().max().unwrap();
            total += left_max.min(right_max) - height[i];
        }
        total
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn trap(height: Vec<i32>) -> i32 {
        let n = height.len();
        let mut prefix_max = vec![0; n];
        let mut suffix_max = vec![0; n];
        prefix_max[0] = height[0];
        for i in 1..n {
            prefix_max[i] = prefix_max[i - 1].max(height[i]);
        }
        suffix_max[n - 1] = height[n - 1];
        for i in (0..n - 1).rev() {
            suffix_max[i] = suffix_max[i + 1].max(height[i]);
        }
        (0..n).map(|i| prefix_max[i].min(suffix_max[i]) - height[i]).sum()
    }
}
*/

impl Solution {
    pub fn trap(height: Vec<i32>) -> i32 {
        let (mut left, mut right) = (0usize, height.len() - 1);
        let (mut left_max, mut right_max, mut total) = (0, 0, 0);
        while left < right {
            if height[left] <= height[right] {
                if left_max > height[left] {
                    total += left_max - height[left];
                } else {
                    left_max = height[left];
                }
                left += 1;
            } else {
                if right_max > height[right] {
                    total += right_max - height[right];
                } else {
                    right_max = height[right];
                }
                right -= 1;
            }
        }
        total
    }
}
