/*
Brute Force

var cherryPickup = function(grid) {
    const m = grid.length, n = grid[0].length;
    const best = (r, c1, c2) => {
        if (c1 < 0 || c1 >= n || c2 < 0 || c2 >= n) return -Infinity;
        const here = c1 === c2 ? grid[r][c1] : grid[r][c1] + grid[r][c2];
        if (r === m - 1) return here;
        let next = -Infinity;
        for (let d1 = -1; d1 <= 1; d1++)
            for (let d2 = -1; d2 <= 1; d2++)
                next = Math.max(next, best(r + 1, c1 + d1, c2 + d2));
        return here + next;
    };
    return best(0, 0, n - 1);
};
*/

/*
Better Approach

var cherryPickup = function(grid) {
    const m = grid.length, n = grid[0].length;
    const memo = new Map();
    const best = (r, c1, c2) => {
        if (c1 < 0 || c1 >= n || c2 < 0 || c2 >= n) return -Infinity;
        const key = (r * n + c1) * n + c2;
        if (memo.has(key)) return memo.get(key);
        let res = c1 === c2 ? grid[r][c1] : grid[r][c1] + grid[r][c2];
        if (r < m - 1) {
            let next = -Infinity;
            for (let d1 = -1; d1 <= 1; d1++)
                for (let d2 = -1; d2 <= 1; d2++)
                    next = Math.max(next, best(r + 1, c1 + d1, c2 + d2));
            res += next;
        }
        memo.set(key, res);
        return res;
    };
    return best(0, 0, n - 1);
};
*/

var cherryPickup = function(grid) {
    const m = grid.length, n = grid[0].length;
    let dp = Array.from({ length: n }, () => new Array(n).fill(-Infinity));
    dp[0][n - 1] = grid[0][0] + (n > 1 ? grid[0][n - 1] : 0);
    for (let r = 1; r < m; r++) {
        const nxt = Array.from({ length: n }, () => new Array(n).fill(-Infinity));
        for (let c1 = 0; c1 < n; c1++) {
            for (let c2 = 0; c2 < n; c2++) {
                let prev = -Infinity;
                for (let p1 = c1 - 1; p1 <= c1 + 1; p1++)
                    for (let p2 = c2 - 1; p2 <= c2 + 1; p2++)
                        if (p1 >= 0 && p1 < n && p2 >= 0 && p2 < n) prev = Math.max(prev, dp[p1][p2]);
                if (prev === -Infinity) continue;
                nxt[c1][c2] = prev + (c1 === c2 ? grid[r][c1] : grid[r][c1] + grid[r][c2]);
            }
        }
        dp = nxt;
    }
    return Math.max(...dp.map(row => Math.max(...row)));
};
