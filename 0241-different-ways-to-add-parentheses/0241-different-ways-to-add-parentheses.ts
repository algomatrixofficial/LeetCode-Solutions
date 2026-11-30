/*
Brute Force

function diffWaysToCompute(expression: string): number[] {
    const res: number[] = [];
    for (let i = 0; i < expression.length; i++) {
        const c = expression[i];
        if (c === '+' || c === '-' || c === '*') {
            const left = diffWaysToCompute(expression.slice(0, i));
            const right = diffWaysToCompute(expression.slice(i + 1));
            for (const a of left)
                for (const b of right)
                    res.push(c === '+' ? a + b : c === '-' ? a - b : a * b);
        }
    }
    if (res.length === 0) res.push(parseInt(expression));
    return res;
}
*/

/*
Better Approach

function diffWaysToCompute(expression: string): number[] {
    const memo = new Map<string, number[]>();
    const solve = (e: string): number[] => {
        if (memo.has(e)) return memo.get(e)!;
        const res: number[] = [];
        for (let i = 0; i < e.length; i++) {
            const c = e[i];
            if (c === '+' || c === '-' || c === '*') {
                for (const a of solve(e.slice(0, i)))
                    for (const b of solve(e.slice(i + 1)))
                        res.push(c === '+' ? a + b : c === '-' ? a - b : a * b);
            }
        }
        if (res.length === 0) res.push(parseInt(e));
        memo.set(e, res);
        return res;
    };
    return solve(expression);
}
*/

function diffWaysToCompute(expression: string): number[] {
    const nums: number[] = [], ops: string[] = [];
    let num = 0;
    for (const c of expression) {
        if (c >= '0' && c <= '9') {
            num = num * 10 + (c.charCodeAt(0) - 48);
        } else {
            nums.push(num);
            ops.push(c);
            num = 0;
        }
    }
    nums.push(num);
    const n = nums.length;
    const dp: number[][][] = Array.from({ length: n }, () => Array.from({ length: n }, () => []));
    for (let i = 0; i < n; i++) dp[i][i] = [nums[i]];
    for (let len = 2; len <= n; len++) {
        for (let i = 0; i + len - 1 < n; i++) {
            const j = i + len - 1;
            for (let k = i; k < j; k++) {
                const op = ops[k];
                for (const a of dp[i][k])
                    for (const b of dp[k + 1][j])
                        dp[i][j].push(op === '+' ? a + b : op === '-' ? a - b : a * b);
            }
        }
    }
    return dp[0][n - 1];
}
