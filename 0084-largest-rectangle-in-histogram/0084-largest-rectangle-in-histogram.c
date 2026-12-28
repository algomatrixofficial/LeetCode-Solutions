/*
Brute Force

int largestRectangleArea(int* heights, int heightsSize) {
    int best = 0;
    for (int i = 0; i < heightsSize; i++) {
        int h = heights[i];
        for (int j = i; j < heightsSize; j++) {
            if (heights[j] < h) h = heights[j];
            if (h * (j - i + 1) > best) best = h * (j - i + 1);
        }
    }
    return best;
}
*/

/*
Better Approach

int largestRectangleArea(int* heights, int heightsSize) {
    int n = heightsSize;
    int* left = malloc(n * sizeof(int));
    int* right = malloc(n * sizeof(int));
    int* st = malloc(n * sizeof(int));
    int top = 0;
    for (int i = 0; i < n; i++) {
        while (top > 0 && heights[st[top - 1]] >= heights[i]) top--;
        left[i] = top == 0 ? -1 : st[top - 1];
        st[top++] = i;
    }
    top = 0;
    for (int i = n - 1; i >= 0; i--) {
        while (top > 0 && heights[st[top - 1]] >= heights[i]) top--;
        right[i] = top == 0 ? n : st[top - 1];
        st[top++] = i;
    }
    int best = 0;
    for (int i = 0; i < n; i++) {
        int area = heights[i] * (right[i] - left[i] - 1);
        if (area > best) best = area;
    }
    free(left);
    free(right);
    free(st);
    return best;
}
*/

int largestRectangleArea(int* heights, int heightsSize) {
    int n = heightsSize, best = 0, top = 0;
    int* st = malloc((n + 1) * sizeof(int));
    for (int i = 0; i <= n; i++) {
        int cur = i == n ? 0 : heights[i];
        while (top > 0 && heights[st[top - 1]] >= cur) {
            int h = heights[st[--top]];
            int left = top == 0 ? -1 : st[top - 1];
            if (h * (i - left - 1) > best) best = h * (i - left - 1);
        }
        st[top++] = i;
    }
    free(st);
    return best;
}
