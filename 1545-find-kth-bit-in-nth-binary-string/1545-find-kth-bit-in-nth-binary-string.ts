/*
Brute Force

function findKthBit(n: number, k: number): string {
    let s = "0";
    for (let i = 2; i <= n; i++) {
        let inv = "";
        for (let j = s.length - 1; j >= 0; j--) inv += s[j] === '0' ? '1' : '0';
        s = s + "1" + inv;
    }
    return s[k - 1];
};
*/

/*
Better Approach

function findKthBit(n: number, k: number): string {
    if (n === 1) return '0';
    const mid = 1 << (n - 1);
    if (k === mid) return '1';
    if (k < mid) return findKthBit(n - 1, k);
    return findKthBit(n - 1, 2 * mid - k) === '0' ? '1' : '0';
};
*/

function findKthBit(n: number, k: number): string {
    if (k & 1) return String((k >> 1) & 1);
    const odd = k / (k & -k);
    return String(1 - ((odd >> 1) & 1));
};
