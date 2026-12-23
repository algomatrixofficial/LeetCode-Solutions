/*
Brute Force

int countSubarrays(int* nums, int numsSize) {
    int count = 0;
    for (int i = 0; i < numsSize; i++)
        for (int j = i + 1; j < numsSize; j++)
            if (nums[j] == nums[i]) {
                count++;
                break;
            }
    return count;
}
*/

int cmpAsc(const void* a, const void* b) {
    int x = *(const int*)a, y = *(const int*)b;
    return (x > y) - (x < y);
}

int countSubarrays(int* nums, int numsSize) {
    int* sorted = malloc(numsSize * sizeof(int));
    memcpy(sorted, nums, numsSize * sizeof(int));
    qsort(sorted, numsSize, sizeof(int), cmpAsc);
    int count = 0;
    for (int i = 1; i < numsSize; i++)
        if (sorted[i] == sorted[i - 1]) count++;
    free(sorted);
    return count;
}
