/*
Brute Force

var minFallingPathSum = function(matrix) {
    const n = matrix.length;
    const fall = (i, j) => {
        if (j < 0 || j >= n) return Infinity;
        if (i === n - 1) return matrix[i][j];
        return matrix[i][j] + Math.min(fall(i + 1, j - 1), fall(i + 1, j), fall(i + 1, j + 1));
    };
    let ans = Infinity;
    for (let j = 0; j < n; j++) ans = Math.min(ans, fall(0, j));
    return ans;
};
*/

/*
Better Approach

var minFallingPathSum = function(matrix) {
    const n = matrix.length;
    const memo = Array.from({ length: n }, () => new Array(n).fill(null));
    const fall = (i, j) => {
        if (j < 0 || j >= n) return Infinity;
        if (i === n - 1) return matrix[i][j];
        if (memo[i][j] !== null) return memo[i][j];
        return memo[i][j] = matrix[i][j] + Math.min(fall(i + 1, j - 1), fall(i + 1, j), fall(i + 1, j + 1));
    };
    let ans = Infinity;
    for (let j = 0; j < n; j++) ans = Math.min(ans, fall(0, j));
    return ans;
};
*/

var minFallingPathSum = function(matrix) {
    const n = matrix.length;
    let dp = matrix[0].slice();
    for (let i = 1; i < n; i++) {
        const cur = new Array(n);
        for (let j = 0; j < n; j++) {
            let best = dp[j];
            if (j > 0) best = Math.min(best, dp[j - 1]);
            if (j < n - 1) best = Math.min(best, dp[j + 1]);
            cur[j] = matrix[i][j] + best;
        }
        dp = cur;
    }
    return Math.min(...dp);
};
