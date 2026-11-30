/*
Brute Force

function countDigitOne(n: number): number {
    let count = 0;
    for (let i = 1; i <= n; i++) {
        for (let x = i; x > 0; x = Math.floor(x / 10)) {
            if (x % 10 === 1) count++;
        }
    }
    return count;
}
*/

/*
Better Approach

function countDigitOne(n: number): number {
    const f = (n: number): number => {
        if (n <= 0) return 0;
        if (n < 10) return 1;
        let p = 1;
        while (p * 10 <= n) p *= 10;
        const first = Math.floor(n / p), rest = n % p;
        const lead = first === 1 ? rest + 1 : p;
        return lead + first * f(p - 1) + f(rest);
    };
    return f(n);
}
*/

function countDigitOne(n: number): number {
    let count = 0;
    for (let m = 1; m <= n; m *= 10) {
        const a = Math.floor(n / m), b = n % m;
        count += Math.floor((a + 8) / 10) * m + (a % 10 === 1 ? b + 1 : 0);
    }
    return count;
}
