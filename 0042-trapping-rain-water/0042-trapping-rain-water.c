/*
Brute Force

int trap(int* height, int heightSize) {
    int total = 0;
    for (int i = 0; i < heightSize; i++) {
        int leftMax = 0, rightMax = 0;
        for (int j = 0; j <= i; j++) if (height[j] > leftMax) leftMax = height[j];
        for (int j = i; j < heightSize; j++) if (height[j] > rightMax) rightMax = height[j];
        total += (leftMax < rightMax ? leftMax : rightMax) - height[i];
    }
    return total;
}
*/

/*
Better Approach

int trap(int* height, int heightSize) {
    int n = heightSize;
    int* prefixMax = malloc(n * sizeof(int));
    int* suffixMax = malloc(n * sizeof(int));
    prefixMax[0] = height[0];
    for (int i = 1; i < n; i++) prefixMax[i] = prefixMax[i - 1] > height[i] ? prefixMax[i - 1] : height[i];
    suffixMax[n - 1] = height[n - 1];
    for (int i = n - 2; i >= 0; i--) suffixMax[i] = suffixMax[i + 1] > height[i] ? suffixMax[i + 1] : height[i];
    int total = 0;
    for (int i = 0; i < n; i++) total += (prefixMax[i] < suffixMax[i] ? prefixMax[i] : suffixMax[i]) - height[i];
    free(prefixMax);
    free(suffixMax);
    return total;
}
*/

int trap(int* height, int heightSize) {
    int left = 0, right = heightSize - 1;
    int leftMax = 0, rightMax = 0, total = 0;
    while (left < right) {
        if (height[left] <= height[right]) {
            if (leftMax > height[left]) total += leftMax - height[left];
            else leftMax = height[left];
            left++;
        } else {
            if (rightMax > height[right]) total += rightMax - height[right];
            else rightMax = height[right];
            right--;
        }
    }
    return total;
}
