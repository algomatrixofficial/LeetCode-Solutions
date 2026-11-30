/*
Brute Force

class Solution {
public:
    int parse(const string& s, int& i) {
        int res = 0, sign = 1;
        while (i < s.size()) {
            char c = s[i];
            if (isdigit(c)) {
                long num = 0;
                while (i < s.size() && isdigit(s[i])) num = num * 10 + (s[i++] - '0');
                res += sign * num;
                continue;
            }
            if (c == '+') sign = 1;
            else if (c == '-') sign = -1;
            else if (c == '(') {
                i++;
                res += sign * parse(s, i);
                continue;
            } else if (c == ')') {
                i++;
                return res;
            }
            i++;
        }
        return res;
    }

    int calculate(string s) {
        int i = 0;
        return parse(s, i);
    }
};
*/

/*
Better Approach

class Solution {
public:
    int calculate(string s) {
        stack<int> signs;
        signs.push(1);
        int sign = 1, res = 0;
        for (int i = 0; i < s.size(); i++) {
            char c = s[i];
            if (c == '+') sign = signs.top();
            else if (c == '-') sign = -signs.top();
            else if (c == '(') signs.push(sign);
            else if (c == ')') signs.pop();
            else if (isdigit(c)) {
                long num = 0;
                while (i < s.size() && isdigit(s[i])) num = num * 10 + (s[i++] - '0');
                i--;
                res += sign * num;
            }
        }
        return res;
    }
};
*/

class Solution {
public:
    int calculate(string s) {
        stack<int> st;
        int res = 0, sign = 1;
        long num = 0;
        for (char c : s) {
            if (isdigit(c)) {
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
                res *= st.top();
                st.pop();
                res += st.top();
                st.pop();
            }
        }
        return res + sign * num;
    }
};
