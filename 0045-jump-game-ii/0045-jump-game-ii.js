/*
Brute Force

var jump = function(nums) {
    const n = nums.length;
    const go = (i) => {
        if (i >= n - 1) return 0;
        let best = Infinity;
        for (let s = 1; s <= nums[i]; s++) best = Math.min(best, 1 + go(i + s));
        return best;
    };
    return go(0);
};
*/

/*
Better Approach

var jump = function(nums) {
    const n = nums.length;
    const dp = new Array(n).fill(Infinity);
    dp[n - 1] = 0;
    for (let i = n - 2; i >= 0; i--)
        for (let s = 1; s <= nums[i] && i + s < n; s++)
            dp[i] = Math.min(dp[i], 1 + dp[i + s]);
    return dp[0];
};
*/

var jump = function(nums) {
    let jumps = 0, end = 0, far = 0;
    for (let i = 0; i + 1 < nums.length; i++) {
        far = Math.max(far, i + nums[i]);
        if (i === end) {
            jumps++;
            end = far;
        }
    }
    return jumps;
};
