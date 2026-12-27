/*
Brute Force

class Solution {
    boolean isPair(char a, char b) {
        return (a == '(' && b == ')') || (a == '[' && b == ']') || (a == '{' && b == '}');
    }

    public boolean isValid(String s) {
        StringBuilder sb = new StringBuilder(s);
        boolean found = true;
        while (found) {
            found = false;
            for (int i = 0; i + 1 < sb.length(); i++) {
                if (isPair(sb.charAt(i), sb.charAt(i + 1))) {
                    sb.delete(i, i + 2);
                    found = true;
                    break;
                }
            }
        }
        return sb.length() == 0;
    }
}
*/

/*
Better Approach

class Solution {
    public boolean isValid(String s) {
        Deque<Character> stack = new ArrayDeque<>();
        for (char val : s.toCharArray()) {
            if (val == '(' || val == '[' || val == '{') stack.push(val);
            else {
                if (stack.isEmpty()) return false;
                char open = stack.pop();
                if (!((open == '(' && val == ')') || (open == '[' && val == ']') || (open == '{' && val == '}'))) return false;
            }
        }
        return stack.isEmpty();
    }
}
*/

class Solution {
    public boolean isValid(String s) {
        if (s.length() % 2 == 1) return false;
        Deque<Character> stack = new ArrayDeque<>();
        for (char val : s.toCharArray()) {
            if (val == '(') stack.push(')');
            else if (val == '[') stack.push(']');
            else if (val == '{') stack.push('}');
            else if (stack.isEmpty() || stack.pop() != val) return false;
        }
        return stack.isEmpty();
    }
}
