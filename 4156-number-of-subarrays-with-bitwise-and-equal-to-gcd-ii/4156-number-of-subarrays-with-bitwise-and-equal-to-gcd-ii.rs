/*
Brute Force

impl Solution {
    pub fn count_subarrays(nums: Vec<i32>, queries: Vec<Vec<i32>>) -> Vec<i64> {
        fn gcd(mut a: i32, mut b: i32) -> i32 {
            while b != 0 {
                let t = a % b;
                a = b;
                b = t;
            }
            a
        }
        let mut ans = Vec::new();
        for q in &queries {
            let (l, r) = (q[0] as usize, q[1] as usize);
            let mut count = 0i64;
            for i in l..=r {
                let (mut a, mut g) = (nums[i], nums[i]);
                for j in i..=r {
                    a &= nums[j];
                    g = gcd(g, nums[j]);
                    if a == g { count += 1; }
                }
            }
            ans.push(count);
        }
        ans
    }
}
*/

impl Solution {
    pub fn count_subarrays(nums: Vec<i32>, queries: Vec<Vec<i32>>) -> Vec<i64> {
        fn gcd(mut a: i32, mut b: i32) -> i32 {
            while b != 0 {
                let t = a % b;
                a = b;
                b = t;
            }
            a
        }
        fn add(b: &mut Vec<i64>, idx: usize, v: i64) {
            let mut i = idx + 1;
            while i < b.len() {
                b[i] += v;
                i += i & i.wrapping_neg();
            }
        }
        fn pre(b: &Vec<i64>, idx: usize) -> i64 {
            let mut s = 0;
            let mut i = idx + 1;
            while i > 0 {
                s += b[i];
                i -= i & i.wrapping_neg();
            }
            s
        }
        let n = nums.len();
        let mut b1 = vec![0i64; n + 2];
        let mut b2 = vec![0i64; n + 2];
        let prefix_sum = |b1: &Vec<i64>, b2: &Vec<i64>, i: i64| -> i64 {
            if i < 0 { 0 } else { pre(b1, i as usize) * (i + 1) - pre(b2, i as usize) }
        };
        let mut by_right: Vec<Vec<usize>> = vec![Vec::new(); n];
        for (k, q) in queries.iter().enumerate() {
            by_right[q[1] as usize].push(k);
        }
        let mut ans = vec![0i64; queries.len()];
        let mut groups: Vec<[i32; 4]> = Vec::new();
        for (j, &x) in nums.iter().enumerate() {
            let jj = j as i32;
            let mut next: Vec<[i32; 4]> = Vec::with_capacity(groups.len() + 1);
            for gr in &groups {
                let (a, g) = (gr[0] & x, gcd(gr[1], x));
                match next.last_mut() {
                    Some(last) if last[0] == a && last[1] == g => last[3] = gr[3],
                    _ => next.push([a, g, gr[2], gr[3]]),
                }
            }
            match next.last_mut() {
                Some(last) if last[0] == x && last[1] == x => last[3] = jj,
                _ => next.push([x, x, jj, jj]),
            }
            groups = next;
            for gr in &groups {
                if gr[0] == gr[1] {
                    let (lo, hi) = (gr[2] as usize, gr[3] as usize);
                    add(&mut b1, lo, 1);
                    add(&mut b1, hi + 1, -1);
                    add(&mut b2, lo, lo as i64);
                    add(&mut b2, hi + 1, -((hi + 1) as i64));
                }
            }
            for &k in &by_right[j] {
                ans[k] = prefix_sum(&b1, &b2, j as i64) - prefix_sum(&b1, &b2, queries[k][0] as i64 - 1);
            }
        }
        ans
    }
}
