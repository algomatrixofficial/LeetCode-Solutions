/*
Brute Force

function longestMirrorSubsequence(nums: number[]): number {
    const n = nums.length;
    let best = 0;
    for (let mask = 1; mask < 2 ** n; mask++) {
        const seq: number[] = [];
        for (let i = 0; i < n; i++) if (Math.floor(mask / 2 ** i) % 2 === 1) seq.push(nums[i]);
        const m = seq.length, half = Math.floor(m / 2);
        let left = 0, right = 0;
        for (let i = 0; i < half; i++) {
            left += seq[i];
            right += seq[m - 1 - i];
        }
        if (left === right) best = Math.max(best, m);
    }
    return best;
}
*/

/*
Better Approach

function longestMirrorSubsequence(nums: number[]): number {
    const reach = (from: number, to: number): Uint8Array[] => {
        const dp = Array.from({ length: 26 }, () => new Uint8Array(1001));
        dp[0][500] = 1;
        for (let i = from; i < to; i++) {
            const x = nums[i];
            for (let k = 25; k >= 1; k--)
                for (let s = 0; s <= 1000; s++)
                    if (dp[k - 1][s] && s + x >= 0 && s + x <= 1000) dp[k][s + x] = 1;
        }
        return dp;
    };
    const n = nums.length;
    let best = 1;
    for (let b = 0; b <= n; b++) {
        const left = reach(0, b), right = reach(b, n);
        for (let k = 1; k < 26; k++)
            for (let s = 0; s <= 1000; s++)
                if (left[k][s] && right[k][s]) best = Math.max(best, 2 * k);
    }
    for (let p = 0; p < n; p++) {
        const left = reach(0, p), right = reach(p + 1, n);
        for (let k = 1; k < 26; k++)
            for (let s = 0; s <= 1000; s++)
                if (left[k][s] && right[k][s]) best = Math.max(best, 2 * k + 1);
    }
    return best;
}
*/

function longestMirrorSubsequence(nums: number[]): number {
    const n = nums.length, W = 26 * 1001;
    const pre = new Uint8Array((n + 1) * W), suf = new Uint8Array((n + 1) * W);
    pre[500] = 1;
    suf[n * W + 500] = 1;
    for (let i = 0; i < n; i++) {
        const x = nums[i], a = i * W, b = (i + 1) * W;
        for (let k = 0; k < 26; k++)
            for (let s = 0; s <= 1000; s++)
                pre[b + k * 1001 + s] = pre[a + k * 1001 + s] || (k > 0 && s - x >= 0 && s - x <= 1000 && pre[a + (k - 1) * 1001 + s - x]) ? 1 : 0;
    }
    for (let i = n - 1; i >= 0; i--) {
        const x = nums[i], a = (i + 1) * W, b = i * W;
        for (let k = 0; k < 26; k++)
            for (let s = 0; s <= 1000; s++)
                suf[b + k * 1001 + s] = suf[a + k * 1001 + s] || (k > 0 && s - x >= 0 && s - x <= 1000 && suf[a + (k - 1) * 1001 + s - x]) ? 1 : 0;
    }
    let best = 1;
    for (let b = 0; b <= n; b++)
        for (let k = 1; k < 26; k++)
            for (let s = 0; s <= 1000; s++)
                if (pre[b * W + k * 1001 + s] && suf[b * W + k * 1001 + s]) best = Math.max(best, 2 * k);
    for (let p = 0; p < n; p++)
        for (let k = 1; k < 26; k++)
            for (let s = 0; s <= 1000; s++)
                if (pre[p * W + k * 1001 + s] && suf[(p + 1) * W + k * 1001 + s]) best = Math.max(best, 2 * k + 1);
    return best;
}
