/*
Brute Force

double extremumRatioSum(int* nums, int numsSize) {
    double total = 0;
    for (int i = 0; i < numsSize; i++)
        for (int j = i; j < numsSize; j++) {
            int mx = nums[i], mn = nums[i];
            for (int k = i; k <= j; k++) {
                if (nums[k] > mx) mx = nums[k];
                if (nums[k] < mn) mn = nums[k];
            }
            total += (double)mx / mn;
        }
    return total;
}
*/

double extremumRatioSum(int* nums, int numsSize) {
    double total = 0;
    for (int i = 0; i < numsSize; i++) {
        int mx = nums[i], mn = nums[i];
        for (int j = i; j < numsSize; j++) {
            if (nums[j] > mx) mx = nums[j];
            if (nums[j] < mn) mn = nums[j];
            total += (double)mx / mn;
        }
    }
    return total;
}
