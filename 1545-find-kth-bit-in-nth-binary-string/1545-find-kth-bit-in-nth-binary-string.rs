/*
Brute Force

impl Solution {
    pub fn find_kth_bit(n: i32, k: i32) -> char {
        let mut s = vec!['0'];
        for _ in 2..=n {
            let inv: Vec<char> = s.iter().rev().map(|&c| if c == '0' { '1' } else { '0' }).collect();
            s.push('1');
            s.extend(inv);
        }
        s[(k - 1) as usize]
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn find_kth_bit(n: i32, k: i32) -> char {
        if n == 1 {
            return '0';
        }
        let mid = 1 << (n - 1);
        if k == mid {
            return '1';
        }
        if k < mid {
            return Self::find_kth_bit(n - 1, k);
        }
        if Self::find_kth_bit(n - 1, 2 * mid - k) == '0' { '1' } else { '0' }
    }
}
*/

impl Solution {
    pub fn find_kth_bit(n: i32, k: i32) -> char {
        if k & 1 == 1 {
            return if (k >> 1) & 1 == 1 { '1' } else { '0' };
        }
        let odd = k / (k & -k);
        if (odd >> 1) & 1 == 1 { '0' } else { '1' }
    }
}
