/*
Brute Force

var minPathSum = function(grid) {
    const m = grid.length, n = grid[0].length;
    const best = (i, j) => {
        if (i === m - 1 && j === n - 1) return grid[i][j];
        if (i === m - 1) return grid[i][j] + best(i, j + 1);
        if (j === n - 1) return grid[i][j] + best(i + 1, j);
        return grid[i][j] + Math.min(best(i + 1, j), best(i, j + 1));
    };
    return best(0, 0);
};
*/

/*
Better Approach

var minPathSum = function(grid) {
    const m = grid.length, n = grid[0].length;
    const memo = Array.from({ length: m }, () => new Array(n).fill(-1));
    const best = (i, j) => {
        if (i === m - 1 && j === n - 1) return grid[i][j];
        if (memo[i][j] !== -1) return memo[i][j];
        let res;
        if (i === m - 1) res = grid[i][j] + best(i, j + 1);
        else if (j === n - 1) res = grid[i][j] + best(i + 1, j);
        else res = grid[i][j] + Math.min(best(i + 1, j), best(i, j + 1));
        return memo[i][j] = res;
    };
    return best(0, 0);
};
*/

var minPathSum = function(grid) {
    const n = grid[0].length;
    const dp = new Array(n).fill(Infinity);
    dp[0] = 0;
    for (const row of grid) {
        for (let j = 0; j < n; j++) {
            const fromLeft = j > 0 ? dp[j - 1] : Infinity;
            dp[j] = row[j] + Math.min(dp[j], fromLeft);
        }
    }
    return dp[n - 1];
};
