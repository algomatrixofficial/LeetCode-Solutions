/*
Brute Force

class Solution {
    func isValid(_ s: String) -> Bool {
        var chars = Array(s)
        var found = true
        while found {
            found = false
            var i = 0
            while i + 1 < chars.count {
                let two = String([chars[i], chars[i + 1]])
                if two == "()" || two == "[]" || two == "{}" {
                    chars.removeSubrange(i...(i + 1))
                    found = true
                    break
                }
                i += 1
            }
        }
        return chars.isEmpty
    }
}
*/

/*
Better Approach

class Solution {
    func isValid(_ s: String) -> Bool {
        var stack = [Character]()
        for val in s {
            if val == "(" || val == "[" || val == "{" {
                stack.append(val)
            } else {
                guard let open = stack.popLast() else { return false }
                let two = String([open, val])
                if two != "()" && two != "[]" && two != "{}" { return false }
            }
        }
        return stack.isEmpty
    }
}
*/

class Solution {
    func isValid(_ s: String) -> Bool {
        if s.count % 2 == 1 { return false }
        var stack = [Character]()
        for val in s {
            switch val {
            case "(": stack.append(")")
            case "[": stack.append("]")
            case "{": stack.append("}")
            default:
                if stack.isEmpty || stack.removeLast() != val { return false }
            }
        }
        return stack.isEmpty
    }
}
