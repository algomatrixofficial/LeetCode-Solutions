/*
Brute Force

function countSubarrays(nums: number[]): number {
    const n = nums.length;
    let count = 0;
    for (let i = 0; i < n; i++)
        for (let j = i + 1; j < n; j++)
            if (nums[j] === nums[i]) {
                count++;
                break;
            }
    return count;
}
*/

function countSubarrays(nums: number[]): number {
    const seen = new Set<number>();
    let count = 0;
    for (const x of nums) {
        if (seen.has(x)) count++;
        else seen.add(x);
    }
    return count;
}
