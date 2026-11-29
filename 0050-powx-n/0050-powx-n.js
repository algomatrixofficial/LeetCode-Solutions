/*
Brute Force

var myPow = function(x, n) {
    if (n < 0) {
        x = 1 / x;
        n = -n;
    }
    let ans = 1;
    for (let i = 0; i < n; i++) ans *= x;
    return ans;
};
*/

/*
Better Approach

var myPow = function(x, n) {
    const power = (e) => {
        if (e === 0) return 1;
        const half = power(Math.floor(e / 2));
        return e % 2 ? half * half * x : half * half;
    };
    if (n < 0) {
        x = 1 / x;
        n = -n;
    }
    return power(n);
};
*/

var myPow = function(x, n) {
    if (n < 0) {
        x = 1 / x;
        n = -n;
    }
    let ans = 1;
    while (n > 0) {
        if (n % 2 === 1) ans *= x;
        x *= x;
        n = Math.floor(n / 2);
    }
    return ans;
};
