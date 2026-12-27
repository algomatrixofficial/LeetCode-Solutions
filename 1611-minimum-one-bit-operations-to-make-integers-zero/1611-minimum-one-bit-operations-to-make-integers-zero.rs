/*
Brute Force

impl Solution {
    pub fn minimum_one_bit_operations(n: i32) -> i32 {
        if n == 0 {
            return 0;
        }
        let n = n as usize;
        let mut limit = 1usize;
        while limit <= n {
            limit <<= 1;
        }
        let mut dist = vec![-1i32; limit];
        let mut q = std::collections::VecDeque::new();
        dist[0] = 0;
        q.push_back(0usize);
        while let Some(x) = q.pop_front() {
            if x == n {
                return dist[x];
            }
            let low = x & x.wrapping_neg();
            let mut next = vec![x ^ 1];
            if low != 0 && (low << 1) < limit {
                next.push(x ^ (low << 1));
            }
            for y in next {
                if dist[y] == -1 {
                    dist[y] = dist[x] + 1;
                    q.push_back(y);
                }
            }
        }
        dist[n]
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn minimum_one_bit_operations(n: i32) -> i32 {
        if n == 0 {
            return 0;
        }
        let b = 31 - n.leading_zeros() as i32;
        ((1 << (b + 1)) - 1) - Self::minimum_one_bit_operations(n ^ (1 << b))
    }
}
*/

impl Solution {
    pub fn minimum_one_bit_operations(n: i32) -> i32 {
        let (mut x, mut ans) = (n, 0);
        while x != 0 {
            ans ^= x;
            x >>= 1;
        }
        ans
    }
}
