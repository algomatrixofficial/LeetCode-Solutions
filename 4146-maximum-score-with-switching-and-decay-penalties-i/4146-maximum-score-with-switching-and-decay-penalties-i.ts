/*
Brute Force

function maxScore(events: number[][], transitionCost: number[][], decay: number[]): number {
    const n = events.length;
    const go = (i: number, s: number, run: number): number => {
        if (i === n) return 0;
        let best = -Infinity;
        for (let c = 0; c < 3; c++) {
            const pen = c === s ? decay[c] * run : transitionCost[s][c];
            best = Math.max(best, events[i][c] - pen + go(i + 1, c, c === s ? run + 1 : 1));
        }
        return best;
    };
    let best = -Infinity;
    for (let s = 0; s < 3; s++) best = Math.max(best, events[0][s] + go(1, s, 1));
    return best;
}
*/

function maxScore(events: number[][], transitionCost: number[][], decay: number[]): number {
    const n = events.length;
    const best: number[][] = Array.from({ length: 3 }, () => new Array(n + 2).fill(-Infinity));
    for (let s = 0; s < 3; s++) best[s][1] = events[0][s];
    for (let i = 1; i < n; i++) {
        const mx = [0, 1, 2].map(p => {
            let m = -Infinity;
            for (let k = 1; k <= i; k++) m = Math.max(m, best[p][k]);
            return m;
        });
        for (let s = 0; s < 3; s++) {
            const row = best[s];
            for (let k = i; k >= 1; k--) row[k + 1] = row[k] - decay[s] * k + events[i][s];
            let sw = -Infinity;
            for (let p = 0; p < 3; p++) if (p !== s) sw = Math.max(sw, mx[p] - transitionCost[p][s]);
            row[1] = sw + events[i][s];
        }
    }
    let ans = -Infinity;
    for (let s = 0; s < 3; s++) for (let k = 1; k <= n; k++) ans = Math.max(ans, best[s][k]);
    return ans;
}
