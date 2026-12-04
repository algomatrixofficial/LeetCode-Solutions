/*
Brute Force

class Solution {
public:
    string decodeString(string s) {
        while (true) {
            int close = s.find(']');
            if (close == string::npos) return s;
            int open = s.rfind('[', close);
            int start = open;
            while (start > 0 && isdigit(s[start - 1])) start--;
            int k = stoi(s.substr(start, open - start));
            string inner = s.substr(open + 1, close - open - 1), rep;
            while (k--) rep += inner;
            s = s.substr(0, start) + rep + s.substr(close + 1);
        }
    }
};
*/

/*
Better Approach

class Solution {
public:
    string decode(const string& s, int& i) {
        string res;
        while (i < s.size() && s[i] != ']') {
            if (isdigit(s[i])) {
                int k = 0;
                while (isdigit(s[i])) k = k * 10 + (s[i++] - '0');
                i++;
                string inner = decode(s, i);
                i++;
                while (k--) res += inner;
            } else {
                res += s[i++];
            }
        }
        return res;
    }

    string decodeString(string s) {
        int i = 0;
        return decode(s, i);
    }
};
*/

class Solution {
public:
    string decodeString(string s) {
        stack<int> counts;
        stack<string> strs;
        string cur;
        int k = 0;
        for (char c : s) {
            if (isdigit(c)) {
                k = k * 10 + (c - '0');
            } else if (c == '[') {
                counts.push(k);
                strs.push(cur);
                k = 0;
                cur.clear();
            } else if (c == ']') {
                string prev = strs.top();
                strs.pop();
                int times = counts.top();
                counts.pop();
                while (times--) prev += cur;
                cur = prev;
            } else {
                cur += c;
            }
        }
        return cur;
    }
};
