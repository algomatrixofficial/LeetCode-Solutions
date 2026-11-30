/*
Brute Force

function isPowerOfTwo(n: number): boolean {
    if (n <= 0) return false;
    while (n % 2 === 0) n /= 2;
    return n === 1;
}
*/

/*
Better Approach

function isPowerOfTwo(n: number): boolean {
    if (n <= 0) return false;
    if (n === 1) return true;
    return n % 2 === 0 && isPowerOfTwo(n / 2);
}
*/

function isPowerOfTwo(n: number): boolean {
    return n > 0 && (n & (n - 1)) === 0;
}
