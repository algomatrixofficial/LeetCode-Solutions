/*
Brute Force

impl Solution {
    pub fn decode_string(s: String) -> String {
        let mut s = s;
        while let Some(close) = s.find(']') {
            let open = s[..close].rfind('[').unwrap();
            let bytes = s.as_bytes();
            let mut start = open;
            while start > 0 && bytes[start - 1].is_ascii_digit() {
                start -= 1;
            }
            let k: usize = s[start..open].parse().unwrap();
            let inner = s[open + 1..close].repeat(k);
            s = format!("{}{}{}", &s[..start], inner, &s[close + 1..]);
        }
        s
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn decode_string(s: String) -> String {
        fn decode(s: &[u8], i: &mut usize) -> String {
            let mut res = String::new();
            while *i < s.len() && s[*i] != b']' {
                if s[*i].is_ascii_digit() {
                    let mut k = 0usize;
                    while s[*i].is_ascii_digit() {
                        k = k * 10 + (s[*i] - b'0') as usize;
                        *i += 1;
                    }
                    *i += 1;
                    let inner = decode(s, i);
                    *i += 1;
                    res.push_str(&inner.repeat(k));
                } else {
                    res.push(s[*i] as char);
                    *i += 1;
                }
            }
            res
        }
        let mut i = 0;
        decode(s.as_bytes(), &mut i)
    }
}
*/

impl Solution {
    pub fn decode_string(s: String) -> String {
        let mut stack: Vec<(String, usize)> = Vec::new();
        let mut cur = String::new();
        let mut k = 0usize;
        for c in s.chars() {
            if let Some(d) = c.to_digit(10) {
                k = k * 10 + d as usize;
            } else if c == '[' {
                stack.push((cur, k));
                cur = String::new();
                k = 0;
            } else if c == ']' {
                let (prev, times) = stack.pop().unwrap();
                cur = prev + &cur.repeat(times);
            } else {
                cur.push(c);
            }
        }
        cur
    }
}
