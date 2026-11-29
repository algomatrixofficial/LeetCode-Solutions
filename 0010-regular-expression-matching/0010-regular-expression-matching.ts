/*
Brute Force

function isMatch(s: string, p: string): boolean {
    const match = (i: number, j: number): boolean => {
        if (j === p.length) return i === s.length;
        const first = i < s.length && (p[j] === s[i] || p[j] === '.');
        if (j + 1 < p.length && p[j + 1] === '*') return match(i, j + 2) || (first && match(i + 1, j));
        return first && match(i + 1, j + 1);
    };
    return match(0, 0);
}
*/

/*
Better Approach

function isMatch(s: string, p: string): boolean {
    const memo = new Map<number, boolean>();
    const match = (i: number, j: number): boolean => {
        const key = i * 100 + j;
        if (memo.has(key)) return memo.get(key)!;
        let ans: boolean;
        if (j === p.length) {
            ans = i === s.length;
        } else {
            const first = i < s.length && (p[j] === s[i] || p[j] === '.');
            if (j + 1 < p.length && p[j + 1] === '*') ans = match(i, j + 2) || (first && match(i + 1, j));
            else ans = first && match(i + 1, j + 1);
        }
        memo.set(key, ans);
        return ans;
    };
    return match(0, 0);
}
*/

function isMatch(s: string, p: string): boolean {
    const m = s.length, n = p.length;
    const dp: boolean[][] = Array.from({ length: m + 1 }, () => new Array(n + 1).fill(false));
    dp[m][n] = true;
    for (let i = m; i >= 0; i--) {
        for (let j = n - 1; j >= 0; j--) {
            const first = i < m && (p[j] === s[i] || p[j] === '.');
            if (j + 1 < n && p[j + 1] === '*') dp[i][j] = dp[i][j + 2] || (first && dp[i + 1][j]);
            else dp[i][j] = first && dp[i + 1][j + 1];
        }
    }
    return dp[0][0];
}
