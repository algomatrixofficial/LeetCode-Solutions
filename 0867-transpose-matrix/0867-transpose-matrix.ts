/*
Brute Force

function transpose(matrix: number[][]): number[][] {
    const m = matrix.length, n = matrix[0].length;
    const res: number[][] = [];
    for (let col = 0; col < n; col++) {
        const row: number[] = [];
        for (let i = 0; i < m; i++)
            for (let j = 0; j < n; j++)
                if (j === col) row.push(matrix[i][j]);
        res.push(row);
    }
    return res;
};
*/

/*
Better Approach

function transpose(matrix: number[][]): number[][] {
    const m = matrix.length, n = matrix[0].length;
    const res: number[][] = [];
    for (let j = 0; j < n; j++) {
        const row: number[] = [];
        for (let i = 0; i < m; i++) row.push(matrix[i][j]);
        res.push(row);
    }
    return res;
};
*/

function transpose(matrix: number[][]): number[][] {
    const m = matrix.length, n = matrix[0].length;
    const res: number[][] = Array.from({ length: n }, () => new Array(m));
    for (let i = 0; i < m; i++)
        for (let j = 0; j < n; j++)
            res[j][i] = matrix[i][j];
    return res;
};
