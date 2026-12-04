/*
Brute Force

public class Solution {
    public string DecodeString(string s) {
        while (true) {
            int close = s.IndexOf(']');
            if (close == -1) return s;
            int open = s.LastIndexOf('[', close);
            int start = open;
            while (start > 0 && char.IsDigit(s[start - 1])) start--;
            int k = int.Parse(s.Substring(start, open - start));
            string inner = s.Substring(open + 1, close - open - 1);
            s = s.Substring(0, start) + string.Concat(Enumerable.Repeat(inner, k)) + s.Substring(close + 1);
        }
    }
}
*/

/*
Better Approach

public class Solution {
    int i = 0;

    string Decode(string s) {
        var res = new StringBuilder();
        while (i < s.Length && s[i] != ']') {
            if (char.IsDigit(s[i])) {
                int k = 0;
                while (char.IsDigit(s[i])) k = k * 10 + (s[i++] - '0');
                i++;
                string inner = Decode(s);
                i++;
                for (int t = 0; t < k; t++) res.Append(inner);
            } else {
                res.Append(s[i++]);
            }
        }
        return res.ToString();
    }

    public string DecodeString(string s) {
        i = 0;
        return Decode(s);
    }
}
*/

public class Solution {
    public string DecodeString(string s) {
        var counts = new Stack<int>();
        var strs = new Stack<StringBuilder>();
        var cur = new StringBuilder();
        int k = 0;
        foreach (char c in s) {
            if (char.IsDigit(c)) {
                k = k * 10 + (c - '0');
            } else if (c == '[') {
                counts.Push(k);
                strs.Push(cur);
                k = 0;
                cur = new StringBuilder();
            } else if (c == ']') {
                var prev = strs.Pop();
                int times = counts.Pop();
                for (int t = 0; t < times; t++) prev.Append(cur);
                cur = prev;
            } else {
                cur.Append(c);
            }
        }
        return cur.ToString();
    }
}
