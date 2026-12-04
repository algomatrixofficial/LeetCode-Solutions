/*
Brute Force

class Solution {
  String decodeString(String s) {
    while (s.contains(']')) {
      int close = s.indexOf(']');
      int open = s.lastIndexOf('[', close);
      int start = open;
      while (start > 0 && '0123456789'.contains(s[start - 1])) start--;
      int k = int.parse(s.substring(start, open));
      s = s.substring(0, start) + s.substring(open + 1, close) * k + s.substring(close + 1);
    }
    return s;
  }
}
*/

/*
Better Approach

class Solution {
  int i = 0;

  String decode(String s) {
    StringBuffer res = StringBuffer();
    while (i < s.length && s[i] != ']') {
      if ('0123456789'.contains(s[i])) {
        int k = 0;
        while ('0123456789'.contains(s[i])) {
          k = k * 10 + int.parse(s[i]);
          i++;
        }
        i++;
        String inner = decode(s);
        i++;
        res.write(inner * k);
      } else {
        res.write(s[i]);
        i++;
      }
    }
    return res.toString();
  }

  String decodeString(String s) {
    i = 0;
    return decode(s);
  }
}
*/

class Solution {
  String decodeString(String s) {
    List<String> strs = [];
    List<int> counts = [];
    String cur = '';
    int k = 0;
    for (int i = 0; i < s.length; i++) {
      String c = s[i];
      int code = s.codeUnitAt(i);
      if (code >= 48 && code <= 57) {
        k = k * 10 + code - 48;
      } else if (c == '[') {
        strs.add(cur);
        counts.add(k);
        cur = '';
        k = 0;
      } else if (c == ']') {
        String prev = strs.removeLast();
        int times = counts.removeLast();
        cur = prev + cur * times;
      } else {
        cur += c;
      }
    }
    return cur;
  }
}
