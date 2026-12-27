/*
Brute Force

impl Solution {
    pub fn extremum_ratio_sum(nums: Vec<i32>) -> i64 {
        let n = nums.len();
        let mut total = 0i64;
        for i in 0..n {
            let (mut mx, mut mn) = (nums[i], nums[i]);
            for j in i..n {
                mx = mx.max(nums[j]);
                mn = mn.min(nums[j]);
                total += (mx / mn) as i64;
            }
        }
        total
    }
}
*/

impl Solution {
    pub fn extremum_ratio_sum(nums: Vec<i32>) -> i64 {
        let a: Vec<i64> = nums.iter().map(|&x| x as i64).collect();
        let n = a.len() as i64;
        let mut sp: Vec<Vec<i64>> = vec![a.clone()];
        let mut j = 1;
        while (1i64 << j) <= n {
            let h = 1usize << (j - 1);
            let len = (n - (1i64 << j) + 1) as usize;
            let cur: Vec<i64> = (0..len).map(|i| sp[j - 1][i].max(sp[j - 1][i + h])).collect();
            sp.push(cur);
            j += 1;
        }
        let rmax = |l: i64, r: i64| -> i64 {
            let k = (63 - ((r - l + 1) as u64).leading_zeros()) as usize;
            sp[k][l as usize].max(sp[k][(r - (1i64 << k) + 1) as usize])
        };
        let mut pl = vec![-1i64; n as usize];
        let mut nr = vec![n; n as usize];
        let mut st: Vec<usize> = Vec::new();
        for i in 0..n as usize {
            while let Some(&t) = st.last() {
                if a[t] > a[i] {
                    nr[t] = i as i64;
                    st.pop();
                } else {
                    break;
                }
            }
            pl[i] = st.last().map_or(-1, |&t| t as i64);
            st.push(i);
        }
        let mut total = 0i64;
        for iu in 0..n as usize {
            let i = iu as i64;
            let (v, l, r) = (a[iu], pl[iu], nr[iu]);
            let tot = (i - l) * (r - i);
            total += tot;
            let lmax = if i - 1 > l { rmax(l + 1, i - 1) } else { 0 };
            let rmx = if r - 1 > i { rmax(i + 1, r - 1) } else { 0 };
            let top = lmax.max(rmx);
            let (mut p, mut q) = (i - 1, i + 1);
            let mut x = 2 * v;
            while x <= top {
                let (mut lp, mut rq) = (l, r);
                if x <= lmax {
                    let mut b = 0usize;
                    while p - (1i64 << b) + 1 > l && sp[b][(p - (1i64 << b) + 1) as usize] < x {
                        p -= 1i64 << b;
                        b += 1;
                    }
                    while b > 0 {
                        b -= 1;
                        let s = p - (1i64 << b) + 1;
                        if s > l && sp[b][s as usize] < x {
                            p = s - 1;
                        }
                    }
                    lp = p;
                }
                if x <= rmx {
                    let mut b = 0usize;
                    while q + (1i64 << b) - 1 < r && sp[b][q as usize] < x {
                        q += 1i64 << b;
                        b += 1;
                    }
                    while b > 0 {
                        b -= 1;
                        if q + (1i64 << b) - 1 < r && sp[b][q as usize] < x {
                            q += 1i64 << b;
                        }
                    }
                    rq = q;
                }
                total += tot - (i - lp) * (rq - i);
                x += v;
            }
        }
        total
    }
}
