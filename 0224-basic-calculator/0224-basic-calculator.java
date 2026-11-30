/*
Brute Force

class Solution {
    int i = 0;

    int parse(String s) {
        int res = 0, sign = 1;
        while (i < s.length()) {
            char c = s.charAt(i);
            if (Character.isDigit(c)) {
                int num = 0;
                while (i < s.length() && Character.isDigit(s.charAt(i))) num = num * 10 + (s.charAt(i++) - '0');
                res += sign * num;
                continue;
            }
            if (c == '+') sign = 1;
            else if (c == '-') sign = -1;
            else if (c == '(') {
                i++;
                res += sign * parse(s);
                continue;
            } else if (c == ')') {
                i++;
                return res;
            }
            i++;
        }
        return res;
    }

    public int calculate(String s) {
        i = 0;
        return parse(s);
    }
}
*/

/*
Better Approach

class Solution {
    public int calculate(String s) {
        Deque<Integer> signs = new ArrayDeque<>();
        signs.push(1);
        int sign = 1, res = 0;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c == '+') sign = signs.peek();
            else if (c == '-') sign = -signs.peek();
            else if (c == '(') signs.push(sign);
            else if (c == ')') signs.pop();
            else if (Character.isDigit(c)) {
                int num = 0;
                while (i < s.length() && Character.isDigit(s.charAt(i))) num = num * 10 + (s.charAt(i++) - '0');
                i--;
                res += sign * num;
            }
        }
        return res;
    }
}
*/

class Solution {
    public int calculate(String s) {
        Deque<Integer> st = new ArrayDeque<>();
        int res = 0, sign = 1, num = 0;
        for (char c : s.toCharArray()) {
            if (Character.isDigit(c)) {
                num = num * 10 + (c - '0');
            } else if (c == '+' || c == '-') {
                res += sign * num;
                num = 0;
                sign = c == '+' ? 1 : -1;
            } else if (c == '(') {
                st.push(res);
                st.push(sign);
                res = 0;
                sign = 1;
            } else if (c == ')') {
                res += sign * num;
                num = 0;
                res *= st.pop();
                res += st.pop();
            }
        }
        return res + sign * num;
    }
}
