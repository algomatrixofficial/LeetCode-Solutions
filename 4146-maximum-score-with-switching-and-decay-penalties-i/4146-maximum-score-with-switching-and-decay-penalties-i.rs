/*
Brute Force

impl Solution {
    fn go(ev: &Vec<Vec<i32>>, tc: &Vec<Vec<i32>>, dc: &Vec<i32>, i: usize, s: usize, run: i64) -> i64 {
        if i == ev.len() { return 0; }
        let mut best = i64::MIN;
        for c in 0..3 {
            let pen = if c == s { dc[c] as i64 * run } else { tc[s][c] as i64 };
            let next = if c == s { run + 1 } else { 1 };
            best = best.max(ev[i][c] as i64 - pen + Self::go(ev, tc, dc, i + 1, c, next));
        }
        best
    }

    pub fn max_score(events: Vec<Vec<i32>>, transition_cost: Vec<Vec<i32>>, decay: Vec<i32>) -> i64 {
        (0..3).map(|s| events[0][s] as i64 + Self::go(&events, &transition_cost, &decay, 1, s, 1)).max().unwrap()
    }
}
*/

impl Solution {
    pub fn max_score(events: Vec<Vec<i32>>, transition_cost: Vec<Vec<i32>>, decay: Vec<i32>) -> i64 {
        let n = events.len();
        let mut best = vec![vec![0i64; n + 2]; 3];
        for s in 0..3 { best[s][1] = events[0][s] as i64; }
        for i in 1..n {
            let mut mx = [i64::MIN; 3];
            for p in 0..3 {
                for k in 1..=i { mx[p] = mx[p].max(best[p][k]); }
            }
            for s in 0..3 {
                for k in (1..=i).rev() {
                    best[s][k + 1] = best[s][k] - decay[s] as i64 * k as i64 + events[i][s] as i64;
                }
                let mut sw = i64::MIN;
                for p in 0..3 {
                    if p != s { sw = sw.max(mx[p] - transition_cost[p][s] as i64); }
                }
                best[s][1] = sw + events[i][s] as i64;
            }
        }
        (0..3).map(|s| *best[s][1..=n].iter().max().unwrap()).max().unwrap()
    }
}
