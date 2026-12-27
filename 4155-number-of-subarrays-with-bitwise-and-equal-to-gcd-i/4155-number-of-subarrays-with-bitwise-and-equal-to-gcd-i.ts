/*
Brute Force

function countSubarrays(nums: number[]): number {
    const gcd = (a: number, b: number): number => {
        while (b) [a, b] = [b, a % b];
        return a;
    };
    const n = nums.length;
    let count = 0;
    for (let i = 0; i < n; i++) {
        let a = nums[i], g = nums[i];
        for (let j = i; j < n; j++) {
            a &= nums[j];
            g = gcd(g, nums[j]);
            if (a === g) count++;
        }
    }
    return count;
}
*/

function countSubarrays(nums: number[]): number {
    const gcd = (a: number, b: number): number => {
        while (b) {
            const t = a % b;
            a = b;
            b = t;
        }
        return a;
    };
    let groups: number[][] = [];
    let count = 0;
    for (let j = 0; j < nums.length; j++) {
        const x = nums[j];
        const next: number[][] = [];
        for (const [a0, g0, lo, hi] of groups) {
            const a = a0 & x, g = gcd(g0, x);
            const last = next[next.length - 1];
            if (last && last[0] === a && last[1] === g) last[3] = hi;
            else next.push([a, g, lo, hi]);
        }
        const last = next[next.length - 1];
        if (last && last[0] === x && last[1] === x) last[3] = j;
        else next.push([x, x, j, j]);
        groups = next;
        for (const [a, g, lo, hi] of groups) if (a === g) count += hi - lo + 1;
    }
    return count;
}
