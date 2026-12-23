/*
Brute Force

function maximalSquare(matrix: string[][]): number {
    const m = matrix.length, n = matrix[0].length;
    const allOnes = (i: number, j: number, k: number): boolean => {
        for (let t = 0; t <= k; t++) {
            if (matrix[i + k][j + t] !== '1' || matrix[i + t][j + k] !== '1') return false;
        }
        return true;
    };
    let best = 0;
    for (let i = 0; i < m; i++) {
        for (let j = 0; j < n; j++) {
            let k = 0;
            while (i + k < m && j + k < n && allOnes(i, j, k)) k++;
            best = Math.max(best, k);
        }
    }
    return best * best;
};
*/

/*
Better Approach

function maximalSquare(matrix: string[][]): number {
    const m = matrix.length, n = matrix[0].length;
    const dp: number[][] = Array.from({ length: m + 1 }, () => new Array(n + 1).fill(0));
    let best = 0;
    for (let i = 1; i <= m; i++) {
        for (let j = 1; j <= n; j++) {
            if (matrix[i - 1][j - 1] === '1') {
                dp[i][j] = 1 + Math.min(dp[i - 1][j], dp[i][j - 1], dp[i - 1][j - 1]);
                best = Math.max(best, dp[i][j]);
            }
        }
    }
    return best * best;
};
*/

function maximalSquare(matrix: string[][]): number {
    const n = matrix[0].length;
    const dp: number[] = new Array(n + 1).fill(0);
    let best = 0;
    for (const row of matrix) {
        let diag = 0;
        for (let j = 1; j <= n; j++) {
            const up = dp[j];
            dp[j] = row[j - 1] === '1' ? 1 + Math.min(up, dp[j - 1], diag) : 0;
            best = Math.max(best, dp[j]);
            diag = up;
        }
    }
    return best * best;
};
