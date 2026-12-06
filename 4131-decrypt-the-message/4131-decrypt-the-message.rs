/*
Brute Force

impl Solution {
    pub fn decrypt_message(s: String) -> String {
        let mut words: Vec<String> = Vec::new();
        for token in s.split(' ') {
            let (letters, key) = token.split_once('#').unwrap();
            let key: u64 = key.parse::<u64>().unwrap() % 26;
            let mut bytes: Vec<u8> = letters.bytes().collect();
            for c in bytes.iter_mut() {
                for _ in 0..key {
                    *c = if *c == b'a' { b'z' } else { *c - 1 };
                }
            }
            words.push(String::from_utf8(bytes).unwrap());
        }
        words.join(" ")
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn decrypt_message(s: String) -> String {
        s.split(' ')
            .map(|token| {
                let (letters, key) = token.split_once('#').unwrap();
                let shift = (key.parse::<u64>().unwrap() % 26) as u8;
                letters.bytes().map(|c| (b'a' + (c - b'a' + 26 - shift) % 26) as char).collect::<String>()
            })
            .collect::<Vec<String>>()
            .join(" ")
    }
}
*/

impl Solution {
    pub fn decrypt_message(s: String) -> String {
        let b = s.as_bytes();
        let n = b.len();
        let mut result: Vec<u8> = Vec::with_capacity(n);
        let mut i = 0;
        while i < n {
            let start = i;
            while b[i] != b'#' {
                i += 1;
            }
            let end = i;
            i += 1;
            let mut shift = 0u32;
            while i < n && b[i] != b' ' {
                shift = (shift * 10 + (b[i] - b'0') as u32) % 26;
                i += 1;
            }
            if !result.is_empty() {
                result.push(b' ');
            }
            for j in start..end {
                result.push(b'a' + ((b[j] - b'a') as u32 + 26 - shift) as u8 % 26);
            }
            i += 1;
        }
        String::from_utf8(result).unwrap()
    }
}
