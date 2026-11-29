/*
Brute Force

function myPow(x: number, n: number): number {
    if (n < 0) {
        x = 1 / x;
        n = -n;
    }
    let ans = 1;
    for (let i = 0; i < n; i++) ans *= x;
    return ans;
}
*/

/*
Better Approach

function myPow(x: number, n: number): number {
    const power = (e: number): number => {
        if (e === 0) return 1;
        const half = power(Math.floor(e / 2));
        return e % 2 ? half * half * x : half * half;
    };
    if (n < 0) {
        x = 1 / x;
        n = -n;
    }
    return power(n);
}
*/

function myPow(x: number, n: number): number {
    const neg = n < 0;
    let e = Math.abs(n);
    let ans = 1;
    while (e > 0) {
        if (e % 2 === 1) ans *= x;
        x *= x;
        e = Math.floor(e / 2);
    }
    return neg ? 1 / ans : ans;
}
