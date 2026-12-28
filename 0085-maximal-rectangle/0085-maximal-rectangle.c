/*
Brute Force

int maximalRectangle(char** matrix, int matrixSize, int* matrixColSize) {
    int m = matrixSize, n = matrixColSize[0], best = 0;
    for (int r1 = 0; r1 < m; r1++)
        for (int c1 = 0; c1 < n; c1++)
            for (int r2 = r1; r2 < m; r2++)
                for (int c2 = c1; c2 < n; c2++) {
                    int ok = 1;
                    for (int r = r1; r <= r2 && ok; r++)
                        for (int c = c1; c <= c2 && ok; c++)
                            if (matrix[r][c] == '0') ok = 0;
                    if (ok && (r2 - r1 + 1) * (c2 - c1 + 1) > best) best = (r2 - r1 + 1) * (c2 - c1 + 1);
                }
    return best;
}
*/

/*
Better Approach

int maximalRectangle(char** matrix, int matrixSize, int* matrixColSize) {
    int m = matrixSize, n = matrixColSize[0], best = 0;
    int width[200][200];
    for (int r = 0; r < m; r++)
        for (int c = 0; c < n; c++)
            width[r][c] = matrix[r][c] == '1' ? (c ? width[r][c - 1] : 0) + 1 : 0;
    for (int r = 0; r < m; r++)
        for (int c = 0; c < n; c++) {
            int w = 1 << 30;
            for (int k = r; k >= 0 && width[k][c] > 0; k--) {
                if (width[k][c] < w) w = width[k][c];
                if (w * (r - k + 1) > best) best = w * (r - k + 1);
            }
        }
    return best;
}
*/

int maximalRectangle(char** matrix, int matrixSize, int* matrixColSize) {
    int n = matrixColSize[0], best = 0;
    int* h = calloc(n + 1, sizeof(int));
    int* st = malloc((n + 1) * sizeof(int));
    for (int r = 0; r < matrixSize; r++) {
        for (int c = 0; c < n; c++) h[c] = matrix[r][c] == '1' ? h[c] + 1 : 0;
        int top = 0;
        for (int i = 0; i <= n; i++) {
            while (top > 0 && h[st[top - 1]] >= h[i]) {
                int height = h[st[--top]];
                int left = top == 0 ? -1 : st[top - 1];
                if (height * (i - left - 1) > best) best = height * (i - left - 1);
            }
            st[top++] = i;
        }
    }
    free(h);
    free(st);
    return best;
}
