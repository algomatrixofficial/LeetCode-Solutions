/*
Brute Force

bool searchMatrix(int** matrix, int matrixSize, int* matrixColSize, int target) {
    for (int i = 0; i < matrixSize; i++)
        for (int j = 0; j < matrixColSize[i]; j++)
            if (matrix[i][j] == target) return true;
    return false;
}
*/

/*
Better Approach

bool searchMatrix(int** matrix, int matrixSize, int* matrixColSize, int target) {
    for (int i = 0; i < matrixSize; i++) {
        int lo = 0, hi = matrixColSize[i] - 1;
        while (lo <= hi) {
            int mid = lo + (hi - lo) / 2;
            if (matrix[i][mid] == target) return true;
            if (matrix[i][mid] < target) lo = mid + 1;
            else hi = mid - 1;
        }
    }
    return false;
}
*/

bool searchMatrix(int** matrix, int matrixSize, int* matrixColSize, int target) {
    int r = 0, c = matrixColSize[0] - 1;
    while (r < matrixSize && c >= 0) {
        if (matrix[r][c] == target) return true;
        if (matrix[r][c] > target) c--;
        else r++;
    }
    return false;
}
