/*
Brute Force

impl Solution {
    pub fn largest_rectangle_area(heights: Vec<i32>) -> i32 {
        let n = heights.len();
        let mut best = 0;
        for i in 0..n {
            let mut h = i32::MAX;
            for j in i..n {
                h = h.min(heights[j]);
                best = best.max(h * (j - i + 1) as i32);
            }
        }
        best
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn largest_rectangle_area(heights: Vec<i32>) -> i32 {
        let n = heights.len();
        let mut left = vec![-1i32; n];
        let mut right = vec![n as i32; n];
        let mut st: Vec<usize> = Vec::new();
        for i in 0..n {
            while let Some(&t) = st.last() {
                if heights[t] >= heights[i] { st.pop(); } else { break; }
            }
            if let Some(&t) = st.last() { left[i] = t as i32; }
            st.push(i);
        }
        st.clear();
        for i in (0..n).rev() {
            while let Some(&t) = st.last() {
                if heights[t] >= heights[i] { st.pop(); } else { break; }
            }
            if let Some(&t) = st.last() { right[i] = t as i32; }
            st.push(i);
        }
        (0..n).map(|i| heights[i] * (right[i] - left[i] - 1)).max().unwrap_or(0)
    }
}
*/

impl Solution {
    pub fn largest_rectangle_area(heights: Vec<i32>) -> i32 {
        let n = heights.len();
        let mut best = 0;
        let mut st: Vec<usize> = Vec::new();
        for i in 0..=n {
            let cur = if i == n { 0 } else { heights[i] };
            while let Some(&t) = st.last() {
                if heights[t] < cur { break; }
                st.pop();
                let left = st.last().map(|&l| l as i32).unwrap_or(-1);
                best = best.max(heights[t] * (i as i32 - left - 1));
            }
            st.push(i);
        }
        best
    }
}
