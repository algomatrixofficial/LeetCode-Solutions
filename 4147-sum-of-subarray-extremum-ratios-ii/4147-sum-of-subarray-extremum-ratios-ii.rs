/*
Brute Force

impl Solution {
    pub fn extremum_ratio_sum(nums: Vec<i32>) -> f64 {
        let n = nums.len();
        let mut total = 0.0;
        for i in 0..n {
            let (mut mx, mut mn) = (nums[i], nums[i]);
            for j in i..n {
                mx = mx.max(nums[j]);
                mn = mn.min(nums[j]);
                total += mx as f64 / mn as f64;
            }
        }
        total
    }
}
*/

impl Solution {
    fn solve(a: &Vec<i32>, lo: usize, hi: usize) -> f64 {
        if lo == hi { return 1.0; }
        let mid = (lo + hi) / 2;
        let mut res = Self::solve(a, lo, mid) + Self::solve(a, mid + 1, hi);
        let m = hi - mid;
        let mut rmx = vec![0i32; m];
        let mut rmn = vec![0i32; m];
        let mut pmx = vec![0.0f64; m + 1];
        let mut pinv = vec![0.0f64; m + 1];
        let mut prat = vec![0.0f64; m + 1];
        let (mut cx, mut cn) = (0i32, i32::MAX);
        for t in 0..m {
            cx = cx.max(a[mid + 1 + t]);
            cn = cn.min(a[mid + 1 + t]);
            rmx[t] = cx;
            rmn[t] = cn;
            pmx[t + 1] = pmx[t] + cx as f64;
            pinv[t + 1] = pinv[t] + 1.0 / cn as f64;
            prat[t + 1] = prat[t] + cx as f64 / cn as f64;
        }
        let (mut p1, mut p2, mut lx, mut ln) = (0usize, 0usize, 0i32, i32::MAX);
        for i in (lo..=mid).rev() {
            lx = lx.max(a[i]);
            ln = ln.min(a[i]);
            while p1 < m && rmx[p1] <= lx { p1 += 1; }
            while p2 < m && rmn[p2] >= ln { p2 += 1; }
            let (x, y) = (p1.min(p2), p1.max(p2));
            res += x as f64 * lx as f64 / ln as f64;
            res += if p1 < p2 { (pmx[y] - pmx[x]) / ln as f64 } else { lx as f64 * (pinv[y] - pinv[x]) };
            res += prat[m] - prat[y];
        }
        res
    }

    pub fn extremum_ratio_sum(nums: Vec<i32>) -> f64 {
        Self::solve(&nums, 0, nums.len() - 1)
    }
}
