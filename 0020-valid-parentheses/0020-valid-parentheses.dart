/*
Brute Force

class Solution {
  bool isValid(String s) {
    bool found = true;
    while (found) {
      found = false;
      for (int i = 0; i + 1 < s.length; i++) {
        String two = s.substring(i, i + 2);
        if (two == "()" || two == "[]" || two == "{}") {
          s = s.substring(0, i) + s.substring(i + 2);
          found = true;
          break;
        }
      }
    }
    return s.isEmpty;
  }
}
*/

/*
Better Approach

class Solution {
  bool isValid(String s) {
    List<String> stack = [];
    for (String val in s.split('')) {
      if (val == '(' || val == '[' || val == '{') {
        stack.add(val);
      } else {
        if (stack.isEmpty) return false;
        String two = stack.removeLast() + val;
        if (two != "()" && two != "[]" && two != "{}") return false;
      }
    }
    return stack.isEmpty;
  }
}
*/

class Solution {
  bool isValid(String s) {
    if (s.length % 2 == 1) return false;
    List<String> stack = [];
    for (String val in s.split('')) {
      if (val == '(') {
        stack.add(')');
      } else if (val == '[') {
        stack.add(']');
      } else if (val == '{') {
        stack.add('}');
      } else if (stack.isEmpty || stack.removeLast() != val) {
        return false;
      }
    }
    return stack.isEmpty;
  }
}
