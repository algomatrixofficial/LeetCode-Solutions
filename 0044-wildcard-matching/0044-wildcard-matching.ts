/*
Brute Force

function isMatch(s: string, p: string): boolean {
    const go = (i: number, j: number): boolean => {
        if (j === p.length) return i === s.length;
        if (p[j] === '*') return go(i, j + 1) || (i < s.length && go(i + 1, j));
        return i < s.length && (p[j] === '?' || p[j] === s[i]) && go(i + 1, j + 1);
    };
    return go(0, 0);
}
*/

/*
Better Approach

function isMatch(s: string, p: string): boolean {
    const m = s.length, n = p.length;
    const dp: boolean[][] = Array.from({ length: m + 1 }, () => new Array(n + 1).fill(false));
    dp[0][0] = true;
    for (let j = 1; j <= n; j++) dp[0][j] = dp[0][j - 1] && p[j - 1] === '*';
    for (let i = 1; i <= m; i++) {
        for (let j = 1; j <= n; j++) {
            if (p[j - 1] === '*') dp[i][j] = dp[i][j - 1] || dp[i - 1][j];
            else dp[i][j] = dp[i - 1][j - 1] && (p[j - 1] === '?' || p[j - 1] === s[i - 1]);
        }
    }
    return dp[m][n];
}
*/

function isMatch(s: string, p: string): boolean {
    let i = 0, j = 0, star = -1, mark = 0;
    while (i < s.length) {
        if (j < p.length && (p[j] === '?' || p[j] === s[i])) {
            i++;
            j++;
        } else if (j < p.length && p[j] === '*') {
            star = j++;
            mark = i;
        } else if (star !== -1) {
            j = star + 1;
            i = ++mark;
        } else {
            return false;
        }
    }
    while (j < p.length && p[j] === '*') j++;
    return j === p.length;
}
