/*
Brute Force

public class Solution {
    bool IsPair(char a, char b) {
        return (a == '(' && b == ')') || (a == '[' && b == ']') || (a == '{' && b == '}');
    }

    public bool IsValid(string s) {
        var sb = new System.Text.StringBuilder(s);
        bool found = true;
        while (found) {
            found = false;
            for (int i = 0; i + 1 < sb.Length; i++) {
                if (IsPair(sb[i], sb[i + 1])) {
                    sb.Remove(i, 2);
                    found = true;
                    break;
                }
            }
        }
        return sb.Length == 0;
    }
}
*/

/*
Better Approach

public class Solution {
    public bool IsValid(string s) {
        var stack = new Stack<char>();
        foreach (char val in s) {
            if (val == '(' || val == '[' || val == '{') stack.Push(val);
            else {
                if (stack.Count == 0) return false;
                char open = stack.Pop();
                if (!((open == '(' && val == ')') || (open == '[' && val == ']') || (open == '{' && val == '}'))) return false;
            }
        }
        return stack.Count == 0;
    }
}
*/

public class Solution {
    public bool IsValid(string s) {
        if (s.Length % 2 == 1) return false;
        var stack = new Stack<char>();
        foreach (char val in s) {
            if (val == '(') stack.Push(')');
            else if (val == '[') stack.Push(']');
            else if (val == '{') stack.Push('}');
            else if (stack.Count == 0 || stack.Pop() != val) return false;
        }
        return stack.Count == 0;
    }
}
