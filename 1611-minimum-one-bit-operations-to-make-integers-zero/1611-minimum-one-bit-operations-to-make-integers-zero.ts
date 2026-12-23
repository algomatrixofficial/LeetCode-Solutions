/*
Brute Force

function minimumOneBitOperations(n: number): number {
    if (n === 0) return 0;
    let limit = 1;
    while (limit <= n) limit *= 2;
    const dist = new Int32Array(limit).fill(-1);
    const q = new Int32Array(limit);
    let head = 0, tail = 0;
    dist[0] = 0;
    q[tail++] = 0;
    while (head < tail) {
        const x = q[head++];
        if (x === n) return dist[x];
        const low = x & -x;
        const next: number[] = [x ^ 1];
        if (low && low * 2 < limit) next.push(x ^ (low * 2));
        for (const y of next) {
            if (dist[y] === -1) {
                dist[y] = dist[x] + 1;
                q[tail++] = y;
            }
        }
    }
    return dist[n];
};
*/

/*
Better Approach

function minimumOneBitOperations(n: number): number {
    if (n === 0) return 0;
    const b = 31 - Math.clz32(n);
    return (2 ** (b + 1) - 1) - minimumOneBitOperations(n ^ (1 << b));
};
*/

function minimumOneBitOperations(n: number): number {
    let ans = 0;
    while (n) {
        ans ^= n;
        n >>= 1;
    }
    return ans;
};
