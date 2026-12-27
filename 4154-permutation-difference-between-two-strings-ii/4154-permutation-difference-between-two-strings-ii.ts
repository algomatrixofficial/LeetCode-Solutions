/*
Brute Force

function findPermutationDifference(s: string, t: string): number {
    const n = s.length;
    const used: boolean[] = new Array(n).fill(false);
    let total = 0;
    for (let i = 0; i < n; i++) {
        for (let j = 0; j < n; j++) {
            if (!used[j] && t[j] === s[i]) {
                used[j] = true;
                total += Math.abs(i - j);
                break;
            }
        }
    }
    return total;
}
*/

function findPermutationDifference(s: string, t: string): number {
    const n = s.length;
    const cnt = new Int32Array(27);
    for (let j = 0; j < n; j++) cnt[t.charCodeAt(j) - 96]++;
    for (let c = 0; c < 26; c++) cnt[c + 1] += cnt[c];
    const pos = new Int32Array(n);
    const fill = cnt.slice();
    for (let j = 0; j < n; j++) pos[fill[t.charCodeAt(j) - 97]++] = j;
    const ptr = cnt.slice();
    let total = 0;
    for (let i = 0; i < n; i++) total += Math.abs(i - pos[ptr[s.charCodeAt(i) - 97]++]);
    return total;
}
