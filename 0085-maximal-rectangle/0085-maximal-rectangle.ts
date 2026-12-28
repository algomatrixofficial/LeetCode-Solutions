/*
Brute Force

function maximalRectangle(matrix: string[][]): number {
    const m = matrix.length, n = matrix[0].length;
    let best = 0;
    for (let r1 = 0; r1 < m; r1++)
        for (let c1 = 0; c1 < n; c1++)
            for (let r2 = r1; r2 < m; r2++)
                for (let c2 = c1; c2 < n; c2++) {
                    let ok = true;
                    for (let r = r1; r <= r2 && ok; r++)
                        for (let c = c1; c <= c2 && ok; c++)
                            if (matrix[r][c] === "0") ok = false;
                    if (ok) best = Math.max(best, (r2 - r1 + 1) * (c2 - c1 + 1));
                }
    return best;
}
*/

/*
Better Approach

function maximalRectangle(matrix: string[][]): number {
    const m = matrix.length, n = matrix[0].length;
    const width: number[][] = Array.from({ length: m }, () => new Array(n).fill(0));
    for (let r = 0; r < m; r++)
        for (let c = 0; c < n; c++)
            if (matrix[r][c] === "1") width[r][c] = (c ? width[r][c - 1] : 0) + 1;
    let best = 0;
    for (let r = 0; r < m; r++)
        for (let c = 0; c < n; c++) {
            let w = Infinity;
            for (let k = r; k >= 0 && width[k][c] > 0; k--) {
                w = Math.min(w, width[k][c]);
                best = Math.max(best, w * (r - k + 1));
            }
        }
    return best;
}
*/

function maximalRectangle(matrix: string[][]): number {
    const n = matrix[0].length;
    const h: number[] = new Array(n + 1).fill(0);
    let best = 0;
    for (const row of matrix) {
        for (let c = 0; c < n; c++) h[c] = row[c] === "1" ? h[c] + 1 : 0;
        const st: number[] = [];
        for (let i = 0; i <= n; i++) {
            while (st.length && h[st[st.length - 1]] >= h[i]) {
                const height = h[st.pop()!];
                const left = st.length ? st[st.length - 1] : -1;
                best = Math.max(best, height * (i - left - 1));
            }
            st.push(i);
        }
    }
    return best;
}
