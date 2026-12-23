/*
Brute Force

class Solution {
  List<List<int>> transpose(List<List<int>> matrix) {
    int m = matrix.length, n = matrix[0].length;
    List<List<int>> res = [];
    for (int col = 0; col < n; col++) {
      List<int> row = [];
      for (int i = 0; i < m; i++) {
        for (int j = 0; j < n; j++) {
          if (j == col) row.add(matrix[i][j]);
        }
      }
      res.add(row);
    }
    return res;
  }
}
*/

/*
Better Approach

class Solution {
  List<List<int>> transpose(List<List<int>> matrix) {
    int m = matrix.length, n = matrix[0].length;
    return List.generate(n, (j) => List.generate(m, (i) => matrix[i][j]));
  }
}
*/

class Solution {
  List<List<int>> transpose(List<List<int>> matrix) {
    int m = matrix.length, n = matrix[0].length;
    List<List<int>> res = List.generate(n, (_) => List.filled(m, 0));
    for (int i = 0; i < m; i++) {
      for (int j = 0; j < n; j++) {
        res[j][i] = matrix[i][j];
      }
    }
    return res;
  }
}
