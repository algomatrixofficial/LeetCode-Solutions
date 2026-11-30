/*
Brute Force

class Solution {
    func calculate(_ s: String) -> Int {
        let a = Array(s)
        var i = 0
        func parse() -> Int {
            var res = 0, sign = 1
            while i < a.count {
                let c = a[i]
                if let d = c.wholeNumberValue {
                    var num = d
                    i += 1
                    while i < a.count, let e = a[i].wholeNumberValue {
                        num = num * 10 + e
                        i += 1
                    }
                    res += sign * num
                    continue
                }
                if c == "+" { sign = 1 }
                else if c == "-" { sign = -1 }
                else if c == "(" {
                    i += 1
                    res += sign * parse()
                    continue
                } else if c == ")" {
                    i += 1
                    return res
                }
                i += 1
            }
            return res
        }
        return parse()
    }
}
*/

/*
Better Approach

class Solution {
    func calculate(_ s: String) -> Int {
        let a = Array(s)
        var signs = [1]
        var sign = 1, res = 0, i = 0
        while i < a.count {
            let c = a[i]
            if c == "+" { sign = signs.last! }
            else if c == "-" { sign = -signs.last! }
            else if c == "(" { signs.append(sign) }
            else if c == ")" { signs.removeLast() }
            else if let d = c.wholeNumberValue {
                var num = d
                i += 1
                while i < a.count, let e = a[i].wholeNumberValue {
                    num = num * 10 + e
                    i += 1
                }
                res += sign * num
                continue
            }
            i += 1
        }
        return res
    }
}
*/

class Solution {
    func calculate(_ s: String) -> Int {
        var st = [Int]()
        var res = 0, sign = 1, num = 0
        for c in s {
            if let d = c.wholeNumberValue {
                num = num * 10 + d
            } else if c == "+" || c == "-" {
                res += sign * num
                num = 0
                sign = c == "+" ? 1 : -1
            } else if c == "(" {
                st.append(res)
                st.append(sign)
                res = 0
                sign = 1
            } else if c == ")" {
                res += sign * num
                num = 0
                res *= st.removeLast()
                res += st.removeLast()
            }
        }
        return res + sign * num
    }
}
