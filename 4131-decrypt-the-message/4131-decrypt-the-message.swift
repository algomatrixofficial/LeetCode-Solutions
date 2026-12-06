/*
Brute Force

class Solution {
    func decryptMessage(_ s: String) -> String {
        var words: [String] = []
        for token in s.split(separator: " ") {
            let parts = token.split(separator: "#")
            let key = Int(parts[1])! % 26
            var letters = Array(parts[0].utf8)
            for i in 0..<letters.count {
                for _ in 0..<key {
                    letters[i] = letters[i] == 97 ? 122 : letters[i] - 1
                }
            }
            words.append(String(decoding: letters, as: UTF8.self))
        }
        return words.joined(separator: " ")
    }
}
*/

/*
Better Approach

class Solution {
    func decryptMessage(_ s: String) -> String {
        return s.split(separator: " ").map { token -> String in
            let parts = token.split(separator: "#")
            let shift = Int(parts[1])! % 26
            let bytes = parts[0].utf8.map { UInt8(97 + (Int($0) - 97 - shift + 26) % 26) }
            return String(decoding: bytes, as: UTF8.self)
        }.joined(separator: " ")
    }
}
*/

class Solution {
    func decryptMessage(_ s: String) -> String {
        let b = Array(s.utf8)
        let n = b.count
        var result: [UInt8] = []
        result.reserveCapacity(n)
        var i = 0
        while i < n {
            let start = i
            while b[i] != 35 { i += 1 }
            let end = i
            i += 1
            var shift = 0
            while i < n && b[i] != 32 {
                shift = (shift * 10 + Int(b[i]) - 48) % 26
                i += 1
            }
            if !result.isEmpty { result.append(32) }
            for j in start..<end { result.append(UInt8(97 + (Int(b[j]) - 97 - shift + 26) % 26)) }
            i += 1
        }
        return String(decoding: result, as: UTF8.self)
    }
}
