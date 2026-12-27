/*
Brute Force

impl Solution {
    pub fn count_subarrays(nums: Vec<i32>) -> i64 {
        fn gcd(mut a: i32, mut b: i32) -> i32 {
            while b != 0 {
                let t = a % b;
                a = b;
                b = t;
            }
            a
        }
        let n = nums.len();
        let mut count = 0i64;
        for i in 0..n {
            let (mut a, mut g) = (nums[i], nums[i]);
            for j in i..n {
                a &= nums[j];
                g = gcd(g, nums[j]);
                if a == g { count += 1; }
            }
        }
        count
    }
}
*/

impl Solution {
    pub fn count_subarrays(nums: Vec<i32>) -> i64 {
        fn gcd(mut a: i32, mut b: i32) -> i32 {
            while b != 0 {
                let t = a % b;
                a = b;
                b = t;
            }
            a
        }
        let mut groups: Vec<[i32; 4]> = Vec::new();
        let mut count = 0i64;
        for (j, &x) in nums.iter().enumerate() {
            let j = j as i32;
            let mut next: Vec<[i32; 4]> = Vec::with_capacity(groups.len() + 1);
            for gr in &groups {
                let (a, g) = (gr[0] & x, gcd(gr[1], x));
                match next.last_mut() {
                    Some(last) if last[0] == a && last[1] == g => last[3] = gr[3],
                    _ => next.push([a, g, gr[2], gr[3]]),
                }
            }
            match next.last_mut() {
                Some(last) if last[0] == x && last[1] == x => last[3] = j,
                _ => next.push([x, x, j, j]),
            }
            groups = next;
            for gr in &groups {
                if gr[0] == gr[1] { count += (gr[3] - gr[2] + 1) as i64; }
            }
        }
        count
    }
}
