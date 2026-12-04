/*
Brute Force

class Solution {
    public String decodeString(String s) {
        while (true) {
            int close = s.indexOf(']');
            if (close == -1) return s;
            int open = s.lastIndexOf('[', close);
            int start = open;
            while (start > 0 && Character.isDigit(s.charAt(start - 1))) start--;
            int k = Integer.parseInt(s.substring(start, open));
            String inner = s.substring(open + 1, close);
            s = s.substring(0, start) + inner.repeat(k) + s.substring(close + 1);
        }
    }
}
*/

/*
Better Approach

class Solution {
    int i = 0;

    String decode(String s) {
        StringBuilder res = new StringBuilder();
        while (i < s.length() && s.charAt(i) != ']') {
            if (Character.isDigit(s.charAt(i))) {
                int k = 0;
                while (Character.isDigit(s.charAt(i))) k = k * 10 + (s.charAt(i++) - '0');
                i++;
                String inner = decode(s);
                i++;
                res.append(inner.repeat(k));
            } else {
                res.append(s.charAt(i++));
            }
        }
        return res.toString();
    }

    public String decodeString(String s) {
        i = 0;
        return decode(s);
    }
}
*/

class Solution {
    public String decodeString(String s) {
        Deque<Integer> counts = new ArrayDeque<>();
        Deque<StringBuilder> strs = new ArrayDeque<>();
        StringBuilder cur = new StringBuilder();
        int k = 0;
        for (char c : s.toCharArray()) {
            if (Character.isDigit(c)) {
                k = k * 10 + (c - '0');
            } else if (c == '[') {
                counts.push(k);
                strs.push(cur);
                k = 0;
                cur = new StringBuilder();
            } else if (c == ']') {
                StringBuilder prev = strs.pop();
                int times = counts.pop();
                for (int t = 0; t < times; t++) prev.append(cur);
                cur = prev;
            } else {
                cur.append(c);
            }
        }
        return cur.toString();
    }
}
