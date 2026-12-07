/*
Brute Force

impl Solution {
    pub fn min_operations(nums: Vec<i32>) -> i32 {
        let mut a = nums;
        let n = a.len();
        let mut ops = 0;
        loop {
            let mut i = 0;
            while i < n / 2 && a[i] == a[n - 1 - i] {
                i += 1;
            }
            if i == n / 2 {
                return ops;
            }
            let (x, y) = (a[i], a[n - 1 - i]);
            for v in a.iter_mut() {
                if *v == x {
                    *v = y;
                }
            }
            ops += 1;
        }
    }
}
*/

/*
Better Approach

use std::collections::{HashMap, HashSet};

impl Solution {
    pub fn min_operations(nums: Vec<i32>) -> i32 {
        let n = nums.len();
        let mut adj: HashMap<i32, Vec<i32>> = HashMap::new();
        for i in 0..n / 2 {
            let (x, y) = (nums[i], nums[n - 1 - i]);
            if x == y {
                continue;
            }
            adj.entry(x).or_default().push(y);
            adj.entry(y).or_default().push(x);
        }
        let mut seen: HashSet<i32> = HashSet::new();
        let mut ops = 0;
        for &start in adj.keys() {
            if !seen.insert(start) {
                continue;
            }
            let mut stack = vec![start];
            let mut size = 0;
            while let Some(v) = stack.pop() {
                size += 1;
                for &w in &adj[&v] {
                    if seen.insert(w) {
                        stack.push(w);
                    }
                }
            }
            ops += size - 1;
        }
        ops
    }
}
*/

use std::collections::HashMap;

impl Solution {
    fn find(parent: &mut HashMap<i32, i32>, start: i32) -> i32 {
        let mut x = start;
        parent.entry(x).or_insert(x);
        while parent[&x] != x {
            let grand = parent[&parent[&x]];
            parent.insert(x, grand);
            x = grand;
        }
        x
    }

    pub fn min_operations(nums: Vec<i32>) -> i32 {
        let n = nums.len();
        let mut parent: HashMap<i32, i32> = HashMap::new();
        let mut ops = 0;
        for i in 0..n / 2 {
            let a = Self::find(&mut parent, nums[i]);
            let b = Self::find(&mut parent, nums[n - 1 - i]);
            if a != b {
                parent.insert(a, b);
                ops += 1;
            }
        }
        ops
    }
}
