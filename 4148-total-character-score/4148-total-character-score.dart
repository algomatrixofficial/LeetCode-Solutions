/*
Brute Force

class Solution {
  int calculateScore(String word, String chars, List<int> limits) {
    int score = 0;
    for (int i = 0; i < chars.length; i++) {
      int used = 0;
      for (int k = 0; k < word.length; k++)
        if (word[k] == chars[i] && used < limits[i]) {
          used++;
          score++;
        }
    }
    return score;
  }
}
*/

class Solution {
  int calculateScore(String word, String chars, List<int> limits) {
    List<int> cnt = List.filled(26, 0);
    for (int c in word.codeUnits) cnt[c - 97]++;
    int score = 0;
    for (int i = 0; i < chars.length; i++) {
      int c = cnt[chars.codeUnitAt(i) - 97];
      score += c < limits[i] ? c : limits[i];
    }
    return score;
  }
}
