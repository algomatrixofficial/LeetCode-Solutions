/*
Brute Force

impl Solution {
    pub fn is_valid(s: String) -> bool {
        let mut b: Vec<u8> = s.into_bytes();
        let mut found = true;
        while found {
            found = false;
            let mut i = 0;
            while i + 1 < b.len() {
                let two = (b[i], b[i + 1]);
                if two == (b'(', b')') || two == (b'[', b']') || two == (b'{', b'}') {
                    b.drain(i..i + 2);
                    found = true;
                    break;
                }
                i += 1;
            }
        }
        b.is_empty()
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn is_valid(s: String) -> bool {
        let mut stack: Vec<u8> = Vec::new();
        for val in s.bytes() {
            if val == b'(' || val == b'[' || val == b'{' {
                stack.push(val);
            } else {
                match stack.pop() {
                    None => return false,
                    Some(open) => {
                        let two = (open, val);
                        if two != (b'(', b')') && two != (b'[', b']') && two != (b'{', b'}') {
                            return false;
                        }
                    }
                }
            }
        }
        stack.is_empty()
    }
}
*/

impl Solution {
    pub fn is_valid(s: String) -> bool {
        if s.len() % 2 == 1 {
            return false;
        }
        let mut stack: Vec<u8> = Vec::new();
        for val in s.bytes() {
            match val {
                b'(' => stack.push(b')'),
                b'[' => stack.push(b']'),
                b'{' => stack.push(b'}'),
                _ => {
                    if stack.pop() != Some(val) {
                        return false;
                    }
                }
            }
        }
        stack.is_empty()
    }
}
