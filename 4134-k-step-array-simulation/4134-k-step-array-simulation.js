/*
Brute Force

var simulateArray = function(nums, k) {
    let a = [...nums];
    const n = a.length;
    for (let step = 0; step < k; step++) {
        const updated = [...a];
        for (let i = 0; i < n; i++) {
            if (i > 0 && a[i] > a[i - 1]) updated[i]++;
            if (i < n - 1 && a[i] <= a[i + 1]) updated[i]--;
        }
        a = updated;
    }
    return a;
};
*/

/*
Better Approach

var simulateArray = function(nums, k) {
    const n = nums.length;
    let cur = [...nums], nxt = new Array(n).fill(0);
    while (k-- > 0) {
        for (let i = 0; i < n; i++) {
            let d = 0;
            if (i > 0 && cur[i] > cur[i - 1]) d++;
            if (i < n - 1 && cur[i] <= cur[i + 1]) d--;
            nxt[i] = cur[i] + d;
        }
        [cur, nxt] = [nxt, cur];
    }
    return cur;
};
*/

var simulateArray = function(nums, k) {
    const n = nums.length;
    while (k-- > 0) {
        let prev = nums[0];
        for (let i = 0; i < n; i++) {
            const cur = nums[i];
            let d = 0;
            if (i > 0 && cur > prev) d++;
            if (i < n - 1 && cur <= nums[i + 1]) d--;
            prev = cur;
            nums[i] = cur + d;
        }
    }
    return nums;
};
