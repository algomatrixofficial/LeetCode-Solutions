/*
Brute Force

function getPermutation(n: number, k: number): string {
    const a: number[] = [];
    for (let i = 1; i <= n; i++) a.push(i);
    for (let step = 1; step < k; step++) {
        let i = n - 2;
        while (a[i] >= a[i + 1]) i--;
        let j = n - 1;
        while (a[j] <= a[i]) j--;
        [a[i], a[j]] = [a[j], a[i]];
        let l = i + 1, r = n - 1;
        while (l < r) {
            [a[l], a[r]] = [a[r], a[l]];
            l++;
            r--;
        }
    }
    return a.join('');
}
*/

/*
Better Approach

function getPermutation(n: number, k: number): string {
    const used: boolean[] = new Array(n + 1).fill(false);
    let count = 0;
    let result = '';
    const dfs = (path: string): boolean => {
        if (path.length === n) {
            count++;
            if (count === k) {
                result = path;
                return true;
            }
            return false;
        }
        for (let d = 1; d <= n; d++) {
            if (used[d]) continue;
            used[d] = true;
            if (dfs(path + d)) return true;
            used[d] = false;
        }
        return false;
    };
    dfs('');
    return result;
}
*/

function getPermutation(n: number, k: number): string {
    const fact: number[] = [1];
    for (let i = 1; i <= n; i++) fact.push(fact[i - 1] * i);
    const digits: number[] = [];
    for (let i = 1; i <= n; i++) digits.push(i);
    let rem = k - 1;
    let res = '';
    for (let i = n; i >= 1; i--) {
        const idx = Math.floor(rem / fact[i - 1]);
        rem %= fact[i - 1];
        res += digits[idx];
        digits.splice(idx, 1);
    }
    return res;
}
