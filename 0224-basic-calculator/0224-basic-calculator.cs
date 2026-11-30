/*
Brute Force

public class Solution {
    int i = 0;

    int Parse(string s) {
        int res = 0, sign = 1;
        while (i < s.Length) {
            char c = s[i];
            if (char.IsDigit(c)) {
                int num = 0;
                while (i < s.Length && char.IsDigit(s[i])) num = num * 10 + (s[i++] - '0');
                res += sign * num;
                continue;
            }
            if (c == '+') sign = 1;
            else if (c == '-') sign = -1;
            else if (c == '(') {
                i++;
                res += sign * Parse(s);
                continue;
            } else if (c == ')') {
                i++;
                return res;
            }
            i++;
        }
        return res;
    }

    public int Calculate(string s) {
        i = 0;
        return Parse(s);
    }
}
*/

/*
Better Approach

public class Solution {
    public int Calculate(string s) {
        var signs = new Stack<int>();
        signs.Push(1);
        int sign = 1, res = 0;
        for (int i = 0; i < s.Length; i++) {
            char c = s[i];
            if (c == '+') sign = signs.Peek();
            else if (c == '-') sign = -signs.Peek();
            else if (c == '(') signs.Push(sign);
            else if (c == ')') signs.Pop();
            else if (char.IsDigit(c)) {
                int num = 0;
                while (i < s.Length && char.IsDigit(s[i])) num = num * 10 + (s[i++] - '0');
                i--;
                res += sign * num;
            }
        }
        return res;
    }
}
*/

public class Solution {
    public int Calculate(string s) {
        var st = new Stack<int>();
        int res = 0, sign = 1, num = 0;
        foreach (char c in s) {
            if (char.IsDigit(c)) {
                num = num * 10 + (c - '0');
            } else if (c == '+' || c == '-') {
                res += sign * num;
                num = 0;
                sign = c == '+' ? 1 : -1;
            } else if (c == '(') {
                st.Push(res);
                st.Push(sign);
                res = 0;
                sign = 1;
            } else if (c == ')') {
                res += sign * num;
                num = 0;
                res *= st.Pop();
                res += st.Pop();
            }
        }
        return res + sign * num;
    }
}
