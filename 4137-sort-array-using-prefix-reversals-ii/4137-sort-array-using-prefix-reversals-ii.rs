/*
Brute Force

use std::collections::HashMap;

impl Solution {
    fn flip(s: u32, p: i32) -> u32 {
        let p = p as u32;
        let low = s & ((1u32 << (3 * p)) - 1);
        let mut res = s ^ low;
        for i in 0..p {
            res |= ((low >> (3 * i)) & 7) << (3 * (p - 1 - i));
        }
        res
    }

    pub fn sort_array(nums: Vec<i32>, pre: Vec<i32>, cost: Vec<i32>) -> i32 {
        let (mut start, mut goal) = (0u32, 0u32);
        for (i, &v) in nums.iter().enumerate() {
            start |= (v as u32) << (3 * i);
            goal |= (i as u32) << (3 * i);
        }
        let mut states = vec![start];
        let mut dist: HashMap<u32, i64> = HashMap::new();
        dist.insert(start, i64::MAX);
        let mut idx = 0;
        while idx < states.len() {
            for &p in &pre {
                let t = Self::flip(states[idx], p);
                if !dist.contains_key(&t) {
                    dist.insert(t, i64::MAX);
                    states.push(t);
                }
            }
            idx += 1;
        }
        if !dist.contains_key(&goal) {
            return -1;
        }
        dist.insert(start, 0);
        let mut changed = true;
        while changed {
            changed = false;
            for &s in &states {
                let d = dist[&s];
                if d == i64::MAX {
                    continue;
                }
                for k in 0..pre.len() {
                    let t = Self::flip(s, pre[k]);
                    if d + (cost[k] as i64) < dist[&t] {
                        dist.insert(t, d + cost[k] as i64);
                        changed = true;
                    }
                }
            }
        }
        dist[&goal] as i32
    }
}
*/

/*
Better Approach

use std::cmp::Reverse;
use std::collections::{BinaryHeap, HashMap};

impl Solution {
    pub fn sort_array(nums: Vec<i32>, pre: Vec<i32>, cost: Vec<i32>) -> i32 {
        let mut goal = nums.clone();
        goal.sort();
        let mut dist: HashMap<Vec<i32>, i64> = HashMap::new();
        let mut pq = BinaryHeap::new();
        dist.insert(nums.clone(), 0);
        pq.push(Reverse((0i64, nums)));
        while let Some(Reverse((d, s))) = pq.pop() {
            if s == goal {
                return d as i32;
            }
            if d > dist[&s] {
                continue;
            }
            for k in 0..pre.len() {
                let mut t = s.clone();
                t[..pre[k] as usize].reverse();
                let nd = d + cost[k] as i64;
                if nd < *dist.get(&t).unwrap_or(&i64::MAX) {
                    dist.insert(t.clone(), nd);
                    pq.push(Reverse((nd, t)));
                }
            }
        }
        -1
    }
}
*/

use std::cmp::Reverse;
use std::collections::{BinaryHeap, HashMap};

impl Solution {
    fn flip(s: u32, p: i32) -> u32 {
        let p = p as u32;
        let low = s & ((1u32 << (3 * p)) - 1);
        let mut res = s ^ low;
        for i in 0..p {
            res |= ((low >> (3 * i)) & 7) << (3 * (p - 1 - i));
        }
        res
    }

    pub fn sort_array(nums: Vec<i32>, pre: Vec<i32>, cost: Vec<i32>) -> i32 {
        let (mut start, mut goal) = (0u32, 0u32);
        for (i, &v) in nums.iter().enumerate() {
            start |= (v as u32) << (3 * i);
            goal |= (i as u32) << (3 * i);
        }
        let mut dist: HashMap<u32, i64> = HashMap::new();
        let mut pq = BinaryHeap::new();
        dist.insert(start, 0);
        pq.push(Reverse((0i64, start)));
        while let Some(Reverse((d, s))) = pq.pop() {
            if s == goal {
                return d as i32;
            }
            if d > dist[&s] {
                continue;
            }
            for k in 0..pre.len() {
                let t = Self::flip(s, pre[k]);
                let nd = d + cost[k] as i64;
                if nd < *dist.get(&t).unwrap_or(&i64::MAX) {
                    dist.insert(t, nd);
                    pq.push(Reverse((nd, t)));
                }
            }
        }
        -1
    }
}
