/*
Brute Force

class Solution {
  int i = 0;

  int parse(String s) {
    int res = 0, sign = 1;
    while (i < s.length) {
      String c = s[i];
      int code = s.codeUnitAt(i);
      if (code >= 48 && code <= 57) {
        int num = 0;
        while (i < s.length && s.codeUnitAt(i) >= 48 && s.codeUnitAt(i) <= 57) {
          num = num * 10 + s.codeUnitAt(i) - 48;
          i++;
        }
        res += sign * num;
        continue;
      }
      if (c == '+') {
        sign = 1;
      } else if (c == '-') {
        sign = -1;
      } else if (c == '(') {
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

  int calculate(String s) {
    i = 0;
    return parse(s);
  }
}
*/

/*
Better Approach

class Solution {
  int calculate(String s) {
    List<int> signs = [1];
    int sign = 1, res = 0;
    for (int i = 0; i < s.length; i++) {
      String c = s[i];
      int code = s.codeUnitAt(i);
      if (c == '+') {
        sign = signs.last;
      } else if (c == '-') {
        sign = -signs.last;
      } else if (c == '(') {
        signs.add(sign);
      } else if (c == ')') {
        signs.removeLast();
      } else if (code >= 48 && code <= 57) {
        int num = 0;
        while (i < s.length && s.codeUnitAt(i) >= 48 && s.codeUnitAt(i) <= 57) {
          num = num * 10 + s.codeUnitAt(i) - 48;
          i++;
        }
        i--;
        res += sign * num;
      }
    }
    return res;
  }
}
*/

class Solution {
  int calculate(String s) {
    List<int> st = [];
    int res = 0, sign = 1, num = 0;
    for (int i = 0; i < s.length; i++) {
      int code = s.codeUnitAt(i);
      String c = s[i];
      if (code >= 48 && code <= 57) {
        num = num * 10 + code - 48;
      } else if (c == '+' || c == '-') {
        res += sign * num;
        num = 0;
        sign = c == '+' ? 1 : -1;
      } else if (c == '(') {
        st.add(res);
        st.add(sign);
        res = 0;
        sign = 1;
      } else if (c == ')') {
        res += sign * num;
        num = 0;
        res *= st.removeLast();
        res += st.removeLast();
      }
    }
    return res + sign * num;
  }
}
