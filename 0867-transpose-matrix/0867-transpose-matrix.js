/*
Brute Force

var transpose = function(matrix) {
    const m = matrix.length, n = matrix[0].length;
    const res = [];
    for (let col = 0; col < n; col++) {
        const row = [];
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

var transpose = function(matrix) {
    const m = matrix.length, n = matrix[0].length;
    const res = [];
    for (let j = 0; j < n; j++) {
        const row = [];
        for (let i = 0; i < m; i++) row.push(matrix[i][j]);
        res.push(row);
    }
    return res;
};
*/

var transpose = function(matrix) {
    const m = matrix.length, n = matrix[0].length;
    const res = Array.from({ length: n }, () => new Array(m));
    for (let i = 0; i < m; i++)
        for (let j = 0; j < n; j++)
            res[j][i] = matrix[i][j];
    return res;
};
