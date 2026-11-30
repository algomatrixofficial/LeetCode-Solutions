/*
Brute Force

class Solution {
    let vals = [1000000000, 1000000, 1000, 100, 90, 80, 70, 60, 50, 40, 30, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1]
    let words = ["Billion", "Million", "Thousand", "Hundred", "Ninety", "Eighty", "Seventy", "Sixty", "Fifty", "Forty", "Thirty", "Twenty", "Nineteen", "Eighteen", "Seventeen", "Sixteen", "Fifteen", "Fourteen", "Thirteen", "Twelve", "Eleven", "Ten", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]

    func go(_ n: Int) -> String {
        for i in 0..<vals.count where n >= vals[i] {
            var res = (vals[i] >= 100 ? go(n / vals[i]) + " " : "") + words[i]
            if n % vals[i] != 0 { res += " " + go(n % vals[i]) }
            return res
        }
        return ""
    }

    func numberToWords(_ num: Int) -> String {
        return num == 0 ? "Zero" : go(num)
    }
}
*/

/*
Better Approach

class Solution {
    let below20 = ["", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"]
    let tens = ["", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"]

    func helper(_ n: Int) -> String {
        if n == 0 { return "" }
        if n < 20 { return below20[n] }
        if n < 100 { return tens[n / 10] + (n % 10 != 0 ? " " + below20[n % 10] : "") }
        let pairs = [(1000000000, "Billion"), (1000000, "Million"), (1000, "Thousand"), (100, "Hundred")]
        for (v, w) in pairs where n >= v {
            let head = v == 100 ? below20[n / v] : helper(n / v)
            return head + " " + w + (n % v != 0 ? " " + helper(n % v) : "")
        }
        return ""
    }

    func numberToWords(_ num: Int) -> String {
        return num == 0 ? "Zero" : helper(num)
    }
}
*/

class Solution {
    func numberToWords(_ num: Int) -> String {
        if num == 0 { return "Zero" }
        let below20 = ["", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"]
        let tens = ["", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"]
        let scales = ["", "Thousand", "Million", "Billion"]
        var parts = [String]()
        var n = num, idx = 0
        while n > 0 {
            let chunk = n % 1000
            if chunk != 0 {
                var words = [String]()
                if chunk >= 100 {
                    words.append(below20[chunk / 100])
                    words.append("Hundred")
                }
                let r = chunk % 100
                if r >= 20 {
                    words.append(tens[r / 10])
                    if r % 10 != 0 { words.append(below20[r % 10]) }
                } else if r > 0 {
                    words.append(below20[r])
                }
                if idx > 0 { words.append(scales[idx]) }
                parts.insert(words.joined(separator: " "), at: 0)
            }
            n /= 1000
            idx += 1
        }
        return parts.joined(separator: " ")
    }
}
