/*
Brute Force

long long extremumRatioSum(int* nums, int numsSize) {
    long long total = 0;
    for (int i = 0; i < numsSize; i++) {
        int mx = nums[i], mn = nums[i];
        for (int j = i; j < numsSize; j++) {
            if (nums[j] > mx) mx = nums[j];
            if (nums[j] < mn) mn = nums[j];
            total += mn / mx;
        }
    }
    return total;
}
*/

long long extremumRatioSum(int* nums, int numsSize) {
    long long total = 0, run = 0;
    for (int i = 0; i < numsSize; i++) {
        run = (i > 0 && nums[i] == nums[i - 1]) ? run + 1 : 1;
        total += run;
    }
    return total;
}
