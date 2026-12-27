/*
Brute Force

function trap(height: number[]): number {
    const n = height.length;
    let total = 0;
    for (let i = 0; i < n; i++) {
        let leftMax = 0, rightMax = 0;
        for (let j = 0; j <= i; j++) leftMax = Math.max(leftMax, height[j]);
        for (let j = i; j < n; j++) rightMax = Math.max(rightMax, height[j]);
        total += Math.min(leftMax, rightMax) - height[i];
    }
    return total;
}
*/

/*
Better Approach

function trap(height: number[]): number {
    const n = height.length;
    const prefixMax: number[] = new Array(n), suffixMax: number[] = new Array(n);
    prefixMax[0] = height[0];
    for (let i = 1; i < n; i++) prefixMax[i] = Math.max(prefixMax[i - 1], height[i]);
    suffixMax[n - 1] = height[n - 1];
    for (let i = n - 2; i >= 0; i--) suffixMax[i] = Math.max(suffixMax[i + 1], height[i]);
    let total = 0;
    for (let i = 0; i < n; i++) total += Math.min(prefixMax[i], suffixMax[i]) - height[i];
    return total;
}
*/

function trap(height: number[]): number {
    let left = 0, right = height.length - 1;
    let leftMax = 0, rightMax = 0, total = 0;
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
