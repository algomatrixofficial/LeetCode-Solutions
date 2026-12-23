/*
Brute Force

var extremumRatioSum = function(nums) {
    const n = nums.length;
    let total = 0;
    for (let i = 0; i < n; i++) {
        let mx = nums[i], mn = nums[i];
        for (let j = i; j < n; j++) {
            mx = Math.max(mx, nums[j]);
            mn = Math.min(mn, nums[j]);
            total += Math.floor(mn / mx);
        }
    }
    return total;
};
*/

var extremumRatioSum = function(nums) {
    let total = 0, run = 0;
    for (let i = 0; i < nums.length; i++) {
        run = (i > 0 && nums[i] === nums[i - 1]) ? run + 1 : 1;
        total += run;
    }
    return total;
};
