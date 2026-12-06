/*
Brute Force

impl Solution {
    fn build(nums: &Vec<i32>, used: &mut Vec<bool>, order: &mut Vec<i32>, sum: i64, k: i64) -> bool {
        if order.len() == nums.len() {
            return true;
        }
        for i in 0..nums.len() {
            if used[i] || sum + nums[i] as i64 == k {
                continue;
            }
            used[i] = true;
            order.push(nums[i]);
            if Self::build(nums, used, order, sum + nums[i] as i64, k) {
                return true;
            }
            order.pop();
            used[i] = false;
        }
        false
    }

    pub fn rearrange_array(nums: Vec<i32>, k: i64) -> Vec<i32> {
        let mut used = vec![false; nums.len()];
        let mut order = Vec::new();
        if Self::build(&nums, &mut used, &mut order, 0, k) { order } else { vec![] }
    }
}
*/

/*
Better Approach

impl Solution {
    fn valid(a: &Vec<i32>, k: i64) -> bool {
        let mut sum = 0i64;
        for &x in a {
            sum += x as i64;
            if sum == k {
                return false;
            }
        }
        true
    }

    pub fn rearrange_array(nums: Vec<i32>, k: i64) -> Vec<i32> {
        let mut a = nums.clone();
        a.sort();
        if Self::valid(&a, k) {
            return a;
        }
        let n = a.len();
        for i in 0..n {
            for j in i + 1..n {
                a.swap(i, j);
                if Self::valid(&a, k) {
                    return a;
                }
                a.swap(i, j);
            }
        }
        for j in 0..n {
            let mut b = a.clone();
            let v = b.remove(j);
            b.push(v);
            if Self::valid(&b, k) {
                return b;
            }
        }
        vec![]
    }
}
*/

impl Solution {
    pub fn rearrange_array(nums: Vec<i32>, k: i64) -> Vec<i32> {
        let mut a = nums;
        a.sort();
        let n = a.len();
        if a.iter().map(|&x| x as i64).sum::<i64>() == k {
            return vec![];
        }
        let mut sum = 0i64;
        for i in 0..n {
            sum += a[i] as i64;
            if sum > k {
                break;
            }
            if sum < k {
                continue;
            }
            for j in i + 1..n {
                if a[j] != a[i] {
                    a.swap(i, j);
                    return a;
                }
            }
            for j in 0..i {
                if a[j] != a[i] {
                    let v = a.remove(j);
                    a.push(v);
                    return a;
                }
            }
            return vec![];
        }
        a
    }
}
