/*
Brute Force

impl Solution {
    pub fn calculate(s: String) -> i32 {
        fn parse(s: &[u8], i: &mut usize) -> i32 {
            let (mut res, mut sign) = (0, 1);
            while *i < s.len() {
                let c = s[*i];
                if c.is_ascii_digit() {
                    let mut num = 0;
                    while *i < s.len() && s[*i].is_ascii_digit() {
                        num = num * 10 + (s[*i] - b'0') as i32;
                        *i += 1;
                    }
                    res += sign * num;
                    continue;
                }
                match c {
                    b'+' => sign = 1,
                    b'-' => sign = -1,
                    b'(' => {
                        *i += 1;
                        res += sign * parse(s, i);
                        continue;
                    }
                    b')' => {
                        *i += 1;
                        return res;
                    }
                    _ => {}
                }
                *i += 1;
            }
            res
        }
        let mut i = 0;
        parse(s.as_bytes(), &mut i)
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn calculate(s: String) -> i32 {
        let s = s.as_bytes();
        let mut signs = vec![1];
        let (mut sign, mut res, mut i) = (1, 0, 0);
        while i < s.len() {
            match s[i] {
                b'+' => sign = *signs.last().unwrap(),
                b'-' => sign = -*signs.last().unwrap(),
                b'(' => signs.push(sign),
                b')' => {
                    signs.pop();
                }
                c if c.is_ascii_digit() => {
                    let mut num = 0;
                    while i < s.len() && s[i].is_ascii_digit() {
                        num = num * 10 + (s[i] - b'0') as i32;
                        i += 1;
                    }
                    res += sign * num;
                    continue;
                }
                _ => {}
            }
            i += 1;
        }
        res
    }
}
*/

impl Solution {
    pub fn calculate(s: String) -> i32 {
        let mut st: Vec<i32> = Vec::new();
        let (mut res, mut sign, mut num) = (0i32, 1i32, 0i32);
        for c in s.bytes() {
            match c {
                b'0'..=b'9' => num = num * 10 + (c - b'0') as i32,
                b'+' | b'-' => {
                    res += sign * num;
                    num = 0;
                    sign = if c == b'+' { 1 } else { -1 };
                }
                b'(' => {
                    st.push(res);
                    st.push(sign);
                    res = 0;
                    sign = 1;
                }
                b')' => {
                    res += sign * num;
                    num = 0;
                    res *= st.pop().unwrap();
                    res += st.pop().unwrap();
                }
                _ => {}
            }
        }
        res + sign * num
    }
}
