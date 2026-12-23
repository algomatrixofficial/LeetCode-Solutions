/*
Brute Force

public class Solution {
    public int[][] Transpose(int[][] matrix) {
        int m = matrix.Length, n = matrix[0].Length;
        int[][] res = new int[n][];
        for (int col = 0; col < n; col++) {
            List<int> row = new List<int>();
            for (int i = 0; i < m; i++)
                for (int j = 0; j < n; j++)
                    if (j == col) row.Add(matrix[i][j]);
            res[col] = row.ToArray();
        }
        return res;
    }
}
*/

/*
Better Approach

public class Solution {
    public int[][] Transpose(int[][] matrix) {
        int m = matrix.Length, n = matrix[0].Length;
        int[][] res = new int[n][];
        for (int j = 0; j < n; j++) {
            int[] row = new int[m];
            for (int i = 0; i < m; i++) row[i] = matrix[i][j];
            res[j] = row;
        }
        return res;
    }
}
*/

public class Solution {
    public int[][] Transpose(int[][] matrix) {
        int m = matrix.Length, n = matrix[0].Length;
        int[][] res = new int[n][];
        for (int j = 0; j < n; j++) res[j] = new int[m];
        for (int i = 0; i < m; i++)
            for (int j = 0; j < n; j++)
                res[j][i] = matrix[i][j];
        return res;
    }
}
