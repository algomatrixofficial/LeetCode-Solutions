/*
Brute Force

public class Solution {
    public bool SearchMatrix(int[][] matrix, int target) {
        foreach (int[] row in matrix)
            foreach (int v in row)
                if (v == target) return true;
        return false;
    }
}
*/

/*
Better Approach

public class Solution {
    public bool SearchMatrix(int[][] matrix, int target) {
        foreach (int[] row in matrix) {
            int lo = 0, hi = row.Length - 1;
            while (lo <= hi) {
                int mid = lo + (hi - lo) / 2;
                if (row[mid] == target) return true;
                if (row[mid] < target) lo = mid + 1;
                else hi = mid - 1;
            }
        }
        return false;
    }
}
*/

public class Solution {
    public bool SearchMatrix(int[][] matrix, int target) {
        int r = 0, c = matrix[0].Length - 1;
        while (r < matrix.Length && c >= 0) {
            if (matrix[r][c] == target) return true;
            if (matrix[r][c] > target) c--;
            else r++;
        }
        return false;
    }
}
