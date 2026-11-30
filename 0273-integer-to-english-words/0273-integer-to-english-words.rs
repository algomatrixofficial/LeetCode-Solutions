/*
Brute Force

impl Solution {
    pub fn number_to_words(num: i32) -> String {
        const VALS: [i32; 31] = [1000000000, 1000000, 1000, 100, 90, 80, 70, 60, 50, 40, 30, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1];
        const WORDS: [&str; 31] = ["Billion", "Million", "Thousand", "Hundred", "Ninety", "Eighty", "Seventy", "Sixty", "Fifty", "Forty", "Thirty", "Twenty", "Nineteen", "Eighteen", "Seventeen", "Sixteen", "Fifteen", "Fourteen", "Thirteen", "Twelve", "Eleven", "Ten", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"];
        fn go(n: i32) -> String {
            for i in 0..31 {
                if n >= VALS[i] {
                    let mut res = String::new();
                    if VALS[i] >= 100 {
                        res.push_str(&go(n / VALS[i]));
                        res.push(' ');
                    }
                    res.push_str(WORDS[i]);
                    if n % VALS[i] != 0 {
                        res.push(' ');
                        res.push_str(&go(n % VALS[i]));
                    }
                    return res;
                }
            }
            String::new()
        }
        if num == 0 { "Zero".to_string() } else { go(num) }
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn number_to_words(num: i32) -> String {
        const BELOW20: [&str; 20] = ["", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"];
        const TENS: [&str; 10] = ["", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"];
        fn helper(n: i32) -> String {
            if n == 0 {
                return String::new();
            }
            if n < 20 {
                return BELOW20[n as usize].to_string();
            }
            if n < 100 {
                let mut s = TENS[(n / 10) as usize].to_string();
                if n % 10 != 0 {
                    s.push(' ');
                    s.push_str(BELOW20[(n % 10) as usize]);
                }
                return s;
            }
            let (v, w) = if n >= 1000000000 {
                (1000000000, "Billion")
            } else if n >= 1000000 {
                (1000000, "Million")
            } else if n >= 1000 {
                (1000, "Thousand")
            } else {
                (100, "Hundred")
            };
            let mut s = format!("{} {}", helper(n / v), w);
            if n % v != 0 {
                s.push(' ');
                s.push_str(&helper(n % v));
            }
            s
        }
        if num == 0 { "Zero".to_string() } else { helper(num) }
    }
}
*/

impl Solution {
    pub fn number_to_words(num: i32) -> String {
        if num == 0 {
            return "Zero".to_string();
        }
        let below20 = ["", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"];
        let tens = ["", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"];
        let scales = ["", "Thousand", "Million", "Billion"];
        let mut parts: Vec<String> = Vec::new();
        let mut n = num as usize;
        let mut idx = 0;
        while n > 0 {
            let chunk = n % 1000;
            if chunk != 0 {
                let mut words: Vec<&str> = Vec::new();
                if chunk >= 100 {
                    words.push(below20[chunk / 100]);
                    words.push("Hundred");
                }
                let r = chunk % 100;
                if r >= 20 {
                    words.push(tens[r / 10]);
                    if r % 10 != 0 {
                        words.push(below20[r % 10]);
                    }
                } else if r > 0 {
                    words.push(below20[r]);
                }
                if idx > 0 {
                    words.push(scales[idx]);
                }
                parts.push(words.join(" "));
            }
            n /= 1000;
            idx += 1;
        }
        parts.reverse();
        parts.join(" ")
    }
}
