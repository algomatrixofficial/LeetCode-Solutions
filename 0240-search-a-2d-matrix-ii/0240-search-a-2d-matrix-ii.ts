/*
Brute Force

function searchMatrix(matrix: number[][], target: number): boolean {
    for (const row of matrix)
        for (const v of row)
            if (v === target) return true;
    return false;
};
*/

/*
Better Approach

function searchMatrix(matrix: number[][], target: number): boolean {
    for (const row of matrix) {
        let lo = 0, hi = row.length - 1;
        while (lo <= hi) {
            const mid = (lo + hi) >> 1;
            if (row[mid] === target) return true;
            if (row[mid] < target) lo = mid + 1;
            else hi = mid - 1;
        }
    }
    return false;
};
*/

function searchMatrix(matrix: number[][], target: number): boolean {
    let r = 0, c = matrix[0].length - 1;
    while (r < matrix.length && c >= 0) {
        if (matrix[r][c] === target) return true;
        if (matrix[r][c] > target) c--;
        else r++;
    }
    return false;
};
