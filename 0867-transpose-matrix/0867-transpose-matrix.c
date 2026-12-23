/*
Brute Force

int** transpose(int** matrix, int matrixSize, int* matrixColSize, int* returnSize, int** returnColumnSizes) {
    int m = matrixSize, n = matrixColSize[0];
    int** res = malloc(sizeof(int*) * n);
    *returnColumnSizes = malloc(sizeof(int) * n);
    for (int col = 0; col < n; col++) {
        res[col] = malloc(sizeof(int) * m);
        int k = 0;
        for (int i = 0; i < m; i++)
            for (int j = 0; j < n; j++)
                if (j == col) res[col][k++] = matrix[i][j];
        (*returnColumnSizes)[col] = m;
    }
    *returnSize = n;
    return res;
}
*/

/*
Better Approach

int** transpose(int** matrix, int matrixSize, int* matrixColSize, int* returnSize, int** returnColumnSizes) {
    int m = matrixSize, n = matrixColSize[0];
    int** res = malloc(sizeof(int*) * n);
    *returnColumnSizes = malloc(sizeof(int) * n);
    for (int j = 0; j < n; j++) {
        res[j] = malloc(sizeof(int) * m);
        for (int i = 0; i < m; i++) res[j][i] = matrix[i][j];
        (*returnColumnSizes)[j] = m;
    }
    *returnSize = n;
    return res;
}
*/

int** transpose(int** matrix, int matrixSize, int* matrixColSize, int* returnSize, int** returnColumnSizes) {
    int m = matrixSize, n = matrixColSize[0];
    int** res = malloc(sizeof(int*) * n);
    *returnColumnSizes = malloc(sizeof(int) * n);
    for (int j = 0; j < n; j++) {
        res[j] = malloc(sizeof(int) * m);
        (*returnColumnSizes)[j] = m;
    }
    for (int i = 0; i < m; i++)
        for (int j = 0; j < n; j++)
            res[j][i] = matrix[i][j];
    *returnSize = n;
    return res;
}
