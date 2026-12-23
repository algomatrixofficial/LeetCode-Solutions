/*
Brute Force

function extremumRatioSum(nums: number[]): number {
    const n = nums.length;
    let total = 0;
    for (let i = 0; i < n; i++)
        for (let j = i; j < n; j++) {
            let mx = nums[i], mn = nums[i];
            for (let k = i; k <= j; k++) {
                mx = Math.max(mx, nums[k]);
                mn = Math.min(mn, nums[k]);
            }
            total += mx / mn;
        }
    return total;
}
*/

function extremumRatioSum(nums: number[]): number {
    const n = nums.length;
    let total = 0;
    for (let i = 0; i < n; i++) {
        let mx = nums[i], mn = nums[i];
        for (let j = i; j < n; j++) {
            mx = Math.max(mx, nums[j]);
            mn = Math.min(mn, nums[j]);
            total += mx / mn;
        }
    }
    return total;
}
