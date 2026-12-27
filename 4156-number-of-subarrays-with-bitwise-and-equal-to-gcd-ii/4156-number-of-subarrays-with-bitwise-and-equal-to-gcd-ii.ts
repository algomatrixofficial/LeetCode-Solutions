/*
Brute Force

function countSubarrays(nums: number[], queries: number[][]): number[] {
    const gcd = (a: number, b: number): number => {
        while (b) [a, b] = [b, a % b];
        return a;
    };
    return queries.map(([l, r]) => {
        let count = 0;
        for (let i = l; i <= r; i++) {
            let a = nums[i], g = nums[i];
            for (let j = i; j <= r; j++) {
                a &= nums[j];
                g = gcd(g, nums[j]);
                if (a === g) count++;
            }
        }
        return count;
    });
}
*/

function countSubarrays(nums: number[], queries: number[][]): number[] {
    const gcd = (a: number, b: number): number => {
        while (b) {
            const t = a % b;
            a = b;
            b = t;
        }
        return a;
    };
    const n = nums.length;
    const b1 = new Float64Array(n + 2), b2 = new Float64Array(n + 2);
    const add = (b: Float64Array, i: number, v: number): void => {
        for (i++; i <= n + 1; i += i & -i) b[i] += v;
    };
    const prefixSum = (i: number): number => {
        if (i < 0) return 0;
        let s1 = 0, s2 = 0;
        for (let j = i + 1; j > 0; j -= j & -j) {
            s1 += b1[j];
            s2 += b2[j];
        }
        return s1 * (i + 1) - s2;
    };
    const byRight: number[][] = Array.from({ length: n }, () => []);
    queries.forEach(([l, r], k) => byRight[r].push(k));
    const ans: number[] = new Array(queries.length).fill(0);
    let groups: number[][] = [];
    for (let j = 0; j < n; j++) {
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
        for (const [a, g, lo, hi] of groups) {
            if (a === g) {
                add(b1, lo, 1);
                add(b1, hi + 1, -1);
                add(b2, lo, lo);
                add(b2, hi + 1, -(hi + 1));
            }
        }
        for (const k of byRight[j]) ans[k] = prefixSum(j) - prefixSum(queries[k][0] - 1);
    }
    return ans;
}
