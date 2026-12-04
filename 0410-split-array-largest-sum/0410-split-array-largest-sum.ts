/*
Brute Force

function splitArray(nums: number[], k: number): number {
    const n = nums.length;
    const solve = (i: number, k: number): number => {
        if (k === 1) {
            let s = 0;
            for (let j = i; j < n; j++) s += nums[j];
            return s;
        }
        let best = Infinity, sum = 0;
        for (let j = i; j <= n - k; j++) {
            sum += nums[j];
            best = Math.min(best, Math.max(sum, solve(j + 1, k - 1)));
        }
        return best;
    };
    return solve(0, k);
}
*/

/*
Better Approach

function splitArray(nums: number[], k: number): number {
    const n = nums.length;
    const pre: number[] = new Array(n + 1).fill(0);
    for (let i = 0; i < n; i++) pre[i + 1] = pre[i] + nums[i];
    const dp: number[][] = Array.from({ length: k + 1 }, () => new Array(n + 1).fill(Infinity));
    dp[0][0] = 0;
    for (let p = 1; p <= k; p++)
        for (let i = 1; i <= n; i++)
            for (let j = p - 1; j < i; j++)
                if (dp[p - 1][j] < Infinity) dp[p][i] = Math.min(dp[p][i], Math.max(dp[p - 1][j], pre[i] - pre[j]));
    return dp[k][n];
}
*/

function splitArray(nums: number[], k: number): number {
    const canSplit = (limit: number): boolean => {
        let parts = 1, sum = 0;
        for (const x of nums) {
            if (sum + x > limit) {
                parts++;
                sum = 0;
            }
            sum += x;
        }
        return parts <= k;
    };
    let lo = Math.max(...nums), hi = nums.reduce((a, b) => a + b, 0);
    while (lo < hi) {
        const mid = Math.floor((lo + hi) / 2);
        if (canSplit(mid)) hi = mid;
        else lo = mid + 1;
    }
    return lo;
}
