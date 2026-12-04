/*
Brute Force

class Solution {
    func decodeString(_ s: String) -> String {
        var a = Array(s)
        while let close = a.firstIndex(of: "]") {
            let open = a[0..<close].lastIndex(of: "[")!
            var start = open
            while start > 0 && a[start - 1].isNumber { start -= 1 }
            let k = Int(String(a[start..<open]))!
            let inner = Array(a[(open + 1)..<close])
            var rep = [Character]()
            for _ in 0..<k { rep += inner }
            a = Array(a[0..<start]) + rep + Array(a[(close + 1)...])
        }
        return String(a)
    }
}
*/

/*
Better Approach

class Solution {
    func decodeString(_ s: String) -> String {
        let a = Array(s)
        var i = 0
        func decode() -> String {
            var res = ""
            while i < a.count && a[i] != "]" {
                if let d = a[i].wholeNumberValue {
                    var k = d
                    i += 1
                    while let e = a[i].wholeNumberValue {
                        k = k * 10 + e
                        i += 1
                    }
                    i += 1
                    let inner = decode()
                    i += 1
                    res += String(repeating: inner, count: k)
                } else {
                    res.append(a[i])
                    i += 1
                }
            }
            return res
        }
        return decode()
    }
}
*/

class Solution {
    func decodeString(_ s: String) -> String {
        var stack = [(String, Int)]()
        var cur = ""
        var k = 0
        for c in s {
            if let d = c.wholeNumberValue {
                k = k * 10 + d
            } else if c == "[" {
                stack.append((cur, k))
                cur = ""
                k = 0
            } else if c == "]" {
                let (prev, times) = stack.removeLast()
                cur = prev + String(repeating: cur, count: times)
            } else {
                cur.append(c)
            }
        }
        return cur
    }
}
