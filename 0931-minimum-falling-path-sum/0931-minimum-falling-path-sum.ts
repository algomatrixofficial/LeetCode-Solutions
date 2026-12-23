/*
Brute Force

function minFallingPathSum(matrix: number[][]): number {
    const n = matrix.length;
    const fall = (i: number, j: number): number => {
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

function minFallingPathSum(matrix: number[][]): number {
    const n = matrix.length;
    const memo: (number | null)[][] = Array.from({ length: n }, () => new Array(n).fill(null));
    const fall = (i: number, j: number): number => {
        if (j < 0 || j >= n) return Infinity;
        if (i === n - 1) return matrix[i][j];
        const cached = memo[i][j];
        if (cached !== null) return cached;
        const res = matrix[i][j] + Math.min(fall(i + 1, j - 1), fall(i + 1, j), fall(i + 1, j + 1));
        memo[i][j] = res;
        return res;
    };
    let ans = Infinity;
    for (let j = 0; j < n; j++) ans = Math.min(ans, fall(0, j));
    return ans;
};
*/

function minFallingPathSum(matrix: number[][]): number {
    const n = matrix.length;
    let dp: number[] = matrix[0].slice();
    for (let i = 1; i < n; i++) {
        const cur: number[] = new Array(n);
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
