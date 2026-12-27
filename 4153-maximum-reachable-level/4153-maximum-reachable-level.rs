/*
Brute Force

impl Solution {
    pub fn max_level(x: i32, fast_rate: i32, slow_rate: i32, t: i32) -> i32 {
        let (mut level, mut time) = (x, t);
        while level < 100 {
            let cost = if level < 70 { fast_rate } else { slow_rate };
            if time < cost { break; }
            time -= cost;
            level += 1;
        }
        level
    }
}
*/

impl Solution {
    pub fn max_level(x: i32, fast_rate: i32, slow_rate: i32, t: i32) -> i32 {
        let (mut level, mut time) = (x, t);
        if level < 70 {
            let k = (70 - level).min(time / fast_rate);
            level += k;
            time -= k * fast_rate;
        }
        if level >= 70 {
            level += (100 - level).min(time / slow_rate);
        }
        level
    }
}
