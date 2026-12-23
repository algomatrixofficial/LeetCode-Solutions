/*
Brute Force

function countGoodArrays(nums: number[]): number {
    const MOD = 1000000007;
    const go = (i: number, prev: number): number => {
        if (i === nums.length) return 1;
        let total = 0;
        for (let v = 1; v <= nums[i]; v++)
            if (i === 0 || Math.abs(v - prev) <= 1) total = (total + go(i + 1, v)) % MOD;
        return total;
    };
    return go(0, 0);
}
*/

function countGoodArrays(nums: number[]): number {
    const MOD = 1000000007;
    let dp: number[] = new Array(102).fill(0);
    for (let v = 1; v <= nums[0]; v++) dp[v] = 1;
    for (let i = 1; i < nums.length; i++) {
        const nd: number[] = new Array(102).fill(0);
        for (let v = 1; v <= nums[i]; v++) nd[v] = (dp[v - 1] + dp[v] + dp[v + 1]) % MOD;
        dp = nd;
    }
    return dp.reduce((a, b) => (a + b) % MOD, 0);
}
