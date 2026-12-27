/*
Brute Force

class Solution {
public:
    int isPair(char a, char b) {
        return (a == '(' && b == ')') || (a == '[' && b == ']') || (a == '{' && b == '}');
    }

    bool isValid(string s) {
        bool found = true;
        while (found) {
            found = false;
            for (int i = 0; i + 1 < (int)s.size(); i++) {
                if (isPair(s[i], s[i + 1])) {
                    s.erase(i, 2);
                    found = true;
                    break;
                }
            }
        }
        return s.empty();
    }
};
*/

/*
Better Approach

class Solution {
public:
    bool isValid(string s) {
        stack<char> st;
        for (char val : s) {
            if (val == '(' || val == '[' || val == '{') st.push(val);
            else {
                if (st.empty()) return false;
                char open = st.top();
                st.pop();
                if (!((open == '(' && val == ')') || (open == '[' && val == ']') || (open == '{' && val == '}'))) return false;
            }
        }
        return st.empty();
    }
};
*/

class Solution {
public:
    bool isValid(string s) {
        if (s.size() % 2 == 1) return false;
        stack<char> st;
        for (char val : s) {
            if (val == '(') st.push(')');
            else if (val == '[') st.push(']');
            else if (val == '{') st.push('}');
            else {
                if (st.empty() || st.top() != val) return false;
                st.pop();
            }
        }
        return st.empty();
    }
};
