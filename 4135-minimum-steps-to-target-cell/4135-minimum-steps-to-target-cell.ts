/*
Brute Force

function minStepsToTarget(grid: number[][], target: number[]): number {
    const m = grid.length, n = grid[0].length;
    const dr = [-1, 0, 1, 0], dc = [0, 1, 0, -1];
    const bfs = (sr: number, sc: number): number => {
        const dist = Array.from({ length: m }, () => new Array(n).fill(-1));
        dist[sr][sc] = 1;
        const q: number[][] = [[sr, sc]];
        for (let h = 0; h < q.length; h++) {
            const [r, c] = q[h];
            if (r === target[0] && c === target[1]) return dist[r][c];
            for (let d = 0; d < 4; d++) {
                if (!(grid[r][c] >> d & 1)) continue;
                const nr = r + dr[d], nc = c + dc[d];
                if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr][nc] !== -1) continue;
                dist[nr][nc] = dist[r][c] + 1;
                q.push([nr, nc]);
            }
        }
        return -1;
    };
    let best = -1;
    for (let r = 0; r < m; r++)
        for (let c = 0; c < n; c++) {
            const g = grid[r][c];
            if ((r === 0 && (g & 1)) || (c === n - 1 && (g & 2)) || (r === m - 1 && (g & 4)) || (c === 0 && (g & 8))) {
                const d = bfs(r, c);
                if (d !== -1 && (best === -1 || d < best)) best = d;
            }
        }
    return best;
}
*/

/*
Better Approach

function minStepsToTarget(grid: number[][], target: number[]): number {
    const m = grid.length, n = grid[0].length;
    const dr = [-1, 0, 1, 0], dc = [0, 1, 0, -1];
    const dist = new Int32Array(m * n).fill(-1);
    const q = new Int32Array(m * n);
    let head = 0, tail = 0;
    dist[target[0] * n + target[1]] = 0;
    q[tail++] = target[0] * n + target[1];
    while (head < tail) {
        const cur = q[head++], r = Math.floor(cur / n), c = cur % n;
        for (let d = 0; d < 4; d++) {
            if (!(grid[r][c] >> d & 1)) continue;
            const nr = r + dr[d], nc = c + dc[d];
            if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr * n + nc] !== -1) continue;
            dist[nr * n + nc] = dist[cur] + 1;
            q[tail++] = nr * n + nc;
        }
    }
    let best = -1;
    for (let r = 0; r < m; r++)
        for (let c = 0; c < n; c++) {
            const g = grid[r][c], d = dist[r * n + c];
            const entrance = (r === 0 && (g & 1)) || (c === n - 1 && (g & 2)) || (r === m - 1 && (g & 4)) || (c === 0 && (g & 8));
            if (entrance && d !== -1 && (best === -1 || d + 1 < best)) best = d + 1;
        }
    return best;
}
*/

function minStepsToTarget(grid: number[][], target: number[]): number {
    const m = grid.length, n = grid[0].length;
    const dr = [-1, 0, 1, 0], dc = [0, 1, 0, -1];
    const dist = new Int32Array(m * n).fill(-1);
    const q = new Int32Array(m * n);
    let head = 0, tail = 0;
    for (let r = 0; r < m; r++)
        for (let c = 0; c < n; c++) {
            const g = grid[r][c];
            if ((r === 0 && (g & 1)) || (c === n - 1 && (g & 2)) || (r === m - 1 && (g & 4)) || (c === 0 && (g & 8))) {
                dist[r * n + c] = 1;
                q[tail++] = r * n + c;
            }
        }
    const goal = target[0] * n + target[1];
    while (head < tail) {
        const cur = q[head++];
        if (cur === goal) return dist[cur];
        const r = Math.floor(cur / n), c = cur % n;
        for (let d = 0; d < 4; d++) {
            if (!(grid[r][c] >> d & 1)) continue;
            const nr = r + dr[d], nc = c + dc[d];
            if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr * n + nc] !== -1) continue;
            dist[nr * n + nc] = dist[cur] + 1;
            q[tail++] = nr * n + nc;
        }
    }
    return -1;
}
