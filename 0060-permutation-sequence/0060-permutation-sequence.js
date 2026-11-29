/*
Brute Force

var getPermutation = function(n, k) {
    const s = [];
    for (let i = 1; i <= n; i++) s.push(i);
    for (let t = 1; t < k; t++) {
        let i = n - 2;
        while (i >= 0 && s[i] >= s[i + 1]) i--;
        let j = n - 1;
        while (s[j] <= s[i]) j--;
        [s[i], s[j]] = [s[j], s[i]];
        for (let l = i + 1, r = n - 1; l < r; l++, r--) [s[l], s[r]] = [s[r], s[l]];
    }
    return s.join('');
};
*/

/*
Better Approach

var getPermutation = function(n, k) {
    let count = 0;
    const used = new Array(n + 1).fill(false);
    const cur = [];
    const dfs = () => {
        if (cur.length === n) return ++count === k;
        for (let d = 1; d <= n; d++) {
            if (used[d]) continue;
            used[d] = true;
            cur.push(d);
            if (dfs()) return true;
            cur.pop();
            used[d] = false;
        }
        return false;
    };
    dfs();
    return cur.join('');
};
*/

var getPermutation = function(n, k) {
    const fact = [1];
    for (let i = 1; i <= n; i++) fact[i] = fact[i - 1] * i;
    const digits = [];
    for (let i = 1; i <= n; i++) digits.push(i);
    k--;
    let ans = '';
    for (let i = n; i >= 1; i--) {
        const idx = Math.floor(k / fact[i - 1]);
        k %= fact[i - 1];
        ans += digits.splice(idx, 1)[0];
    }
    return ans;
};
