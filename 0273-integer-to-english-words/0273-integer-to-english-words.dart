/*
Brute Force

class Solution {
  List<int> vals = [1000000000, 1000000, 1000, 100, 90, 80, 70, 60, 50, 40, 30, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1];
  List<String> words = ["Billion", "Million", "Thousand", "Hundred", "Ninety", "Eighty", "Seventy", "Sixty", "Fifty", "Forty", "Thirty", "Twenty", "Nineteen", "Eighteen", "Seventeen", "Sixteen", "Fifteen", "Fourteen", "Thirteen", "Twelve", "Eleven", "Ten", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"];

  String go(int n) {
    for (int i = 0; i < vals.length; i++) {
      if (n >= vals[i]) {
        String res = (vals[i] >= 100 ? go(n ~/ vals[i]) + " " : "") + words[i];
        if (n % vals[i] != 0) res += " " + go(n % vals[i]);
        return res;
      }
    }
    return "";
  }

  String numberToWords(int num) => num == 0 ? "Zero" : go(num);
}
*/

/*
Better Approach

class Solution {
  List<String> below20 = ["", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"];
  List<String> tens = ["", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"];

  String helper(int n) {
    if (n == 0) return "";
    if (n < 20) return below20[n];
    if (n < 100) return tens[n ~/ 10] + (n % 10 != 0 ? " " + below20[n % 10] : "");
    if (n < 1000) return below20[n ~/ 100] + " Hundred" + (n % 100 != 0 ? " " + helper(n % 100) : "");
    if (n < 1000000) return helper(n ~/ 1000) + " Thousand" + (n % 1000 != 0 ? " " + helper(n % 1000) : "");
    if (n < 1000000000) return helper(n ~/ 1000000) + " Million" + (n % 1000000 != 0 ? " " + helper(n % 1000000) : "");
    return helper(n ~/ 1000000000) + " Billion" + (n % 1000000000 != 0 ? " " + helper(n % 1000000000) : "");
  }

  String numberToWords(int num) => num == 0 ? "Zero" : helper(num);
}
*/

class Solution {
  String numberToWords(int num) {
    if (num == 0) return "Zero";
    List<String> below20 = ["", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"];
    List<String> tens = ["", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"];
    List<String> scales = ["", "Thousand", "Million", "Billion"];
    List<String> parts = [];
    int idx = 0;
    while (num > 0) {
      int chunk = num % 1000;
      if (chunk != 0) {
        List<String> words = [];
        if (chunk >= 100) {
          words.add(below20[chunk ~/ 100]);
          words.add("Hundred");
        }
        int r = chunk % 100;
        if (r >= 20) {
          words.add(tens[r ~/ 10]);
          if (r % 10 != 0) words.add(below20[r % 10]);
        } else if (r > 0) {
          words.add(below20[r]);
        }
        if (idx > 0) words.add(scales[idx]);
        parts.insert(0, words.join(" "));
      }
      num ~/= 1000;
      idx++;
    }
    return parts.join(" ");
  }
}
