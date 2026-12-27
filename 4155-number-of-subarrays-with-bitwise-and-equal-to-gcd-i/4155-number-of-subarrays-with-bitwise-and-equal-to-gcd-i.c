/*
Brute Force

int gcdOf(int a, int b) {
    while (b) {
        int t = a % b;
        a = b;
        b = t;
    }
    return a;
}

long long countSubarrays(int* nums, int numsSize) {
    long long count = 0;
    for (int i = 0; i < numsSize; i++) {
        int a = nums[i], g = nums[i];
        for (int j = i; j < numsSize; j++) {
            a &= nums[j];
            g = gcdOf(g, nums[j]);
            if (a == g) count++;
        }
    }
    return count;
}
*/

int gcdOf(int a, int b) {
    while (b) {
        int t = a % b;
        a = b;
        b = t;
    }
    return a;
}

long long countSubarrays(int* nums, int numsSize) {
    int ga[70], gg[70], glo[70], ghi[70];
    int na[70], ng[70], nlo[70], nhi[70];
    int size = 0;
    long long count = 0;
    for (int j = 0; j < numsSize; j++) {
        int x = nums[j], m = 0;
        for (int k = 0; k < size; k++) {
            int a = ga[k] & x, g = gcdOf(gg[k], x);
            if (m > 0 && na[m - 1] == a && ng[m - 1] == g) nhi[m - 1] = ghi[k];
            else {
                na[m] = a;
                ng[m] = g;
                nlo[m] = glo[k];
                nhi[m] = ghi[k];
                m++;
            }
        }
        if (m > 0 && na[m - 1] == x && ng[m - 1] == x) nhi[m - 1] = j;
        else {
            na[m] = x;
            ng[m] = x;
            nlo[m] = j;
            nhi[m] = j;
            m++;
        }
        for (int k = 0; k < m; k++) {
            ga[k] = na[k];
            gg[k] = ng[k];
            glo[k] = nlo[k];
            ghi[k] = nhi[k];
            if (ga[k] == gg[k]) count += ghi[k] - glo[k] + 1;
        }
        size = m;
    }
    return count;
}
