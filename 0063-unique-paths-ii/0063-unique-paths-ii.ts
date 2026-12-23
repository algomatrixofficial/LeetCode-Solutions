/*
Brute Force

function uniquePathsWithObstacles(obstacleGrid: number[][]): number {
    const m = obstacleGrid.length, n = obstacleGrid[0].length;
    const paths = (i: number, j: number): number => {
        if (i >= m || j >= n || obstacleGrid[i][j] === 1) return 0;
        if (i === m - 1 && j === n - 1) return 1;
        return paths(i + 1, j) + paths(i, j + 1);
    };
    return paths(0, 0);
};
*/

/*
Better Approach

function uniquePathsWithObstacles(obstacleGrid: number[][]): number {
    const m = obstacleGrid.length, n = obstacleGrid[0].length;
    const memo: number[][] = Array.from({ length: m }, () => new Array(n).fill(-1));
    const paths = (i: number, j: number): number => {
        if (i >= m || j >= n || obstacleGrid[i][j] === 1) return 0;
        if (i === m - 1 && j === n - 1) return 1;
        if (memo[i][j] !== -1) return memo[i][j];
        return memo[i][j] = paths(i + 1, j) + paths(i, j + 1);
    };
    return paths(0, 0);
};
*/

function uniquePathsWithObstacles(obstacleGrid: number[][]): number {
    const n = obstacleGrid[0].length;
    const dp: number[] = new Array(n).fill(0);
    dp[0] = 1;
    for (const row of obstacleGrid) {
        for (let j = 0; j < n; j++) {
            if (row[j] === 1) dp[j] = 0;
            else if (j > 0) dp[j] += dp[j - 1];
        }
    }
    return dp[n - 1];
};
