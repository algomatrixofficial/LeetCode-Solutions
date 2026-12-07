/*
Brute Force

function sortArray(nums: number[], pre: number[], cost: number[]): number {
    const flip = (s: number[], p: number): number[] => [...s.slice(0, p).reverse(), ...s.slice(p)];
    const start = nums.join(','), goal = [...nums].sort((a, b) => a - b).join(',');
    const states = new Map<string, number[]>([[start, nums]]);
    let frontier: number[][] = [nums];
    while (frontier.length) {
        const nxt: number[][] = [];
        for (const s of frontier)
            for (const p of pre) {
                const t = flip(s, p), key = t.join(',');
                if (!states.has(key)) {
                    states.set(key, t);
                    nxt.push(t);
                }
            }
        frontier = nxt;
    }
    if (!states.has(goal)) return -1;
    const dist = new Map<string, number>();
    for (const key of states.keys()) dist.set(key, Infinity);
    dist.set(start, 0);
    let changed = true;
    while (changed) {
        changed = false;
        for (const [key, s] of states) {
            const d = dist.get(key)!;
            if (d === Infinity) continue;
            pre.forEach((p, k) => {
                const tk = flip(s, p).join(',');
                if (d + cost[k] < dist.get(tk)!) {
                    dist.set(tk, d + cost[k]);
                    changed = true;
                }
            });
        }
    }
    return dist.get(goal)!;
}
*/

/*
Better Approach

function sortArray(nums: number[], pre: number[], cost: number[]): number {
    const heap: [number, any][] = [];
    const push = (item: [number, any]): void => {
        heap.push(item);
        let i = heap.length - 1;
        while (i > 0) {
            const p = (i - 1) >> 1;
            if (heap[p][0] <= heap[i][0]) break;
            [heap[p], heap[i]] = [heap[i], heap[p]];
            i = p;
        }
    };
    const pop = (): [number, any] => {
        const top = heap[0], last = heap.pop()!;
        if (heap.length) {
            heap[0] = last;
            let i = 0;
            while (true) {
                const l = 2 * i + 1, r = l + 1;
                let m = i;
                if (l < heap.length && heap[l][0] < heap[m][0]) m = l;
                if (r < heap.length && heap[r][0] < heap[m][0]) m = r;
                if (m === i) break;
                [heap[m], heap[i]] = [heap[i], heap[m]];
                i = m;
            }
        }
        return top;
    };
    const goal = [...nums].sort((a, b) => a - b).join(',');
    const dist = new Map<string, number>([[nums.join(','), 0]]);
    push([0, nums]);
    while (heap.length) {
        const [d, s] = pop();
        const key = s.join(',');
        if (key === goal) return d;
        if (d > dist.get(key)!) continue;
        pre.forEach((p, k) => {
            const t: number[] = [...s.slice(0, p).reverse(), ...s.slice(p)], tk = t.join(',');
            if (!dist.has(tk) || d + cost[k] < dist.get(tk)!) {
                dist.set(tk, d + cost[k]);
                push([d + cost[k], t]);
            }
        });
    }
    return -1;
}
*/

function sortArray(nums: number[], pre: number[], cost: number[]): number {
    const n = nums.length;
    const flip = (s: number, p: number): number => {
        const low = s & ((1 << (3 * p)) - 1);
        let res = s ^ low;
        for (let i = 0; i < p; i++) res |= ((low >> (3 * i)) & 7) << (3 * (p - 1 - i));
        return res;
    };
    let start = 0, goal = 0;
    for (let i = 0; i < n; i++) {
        start |= nums[i] << (3 * i);
        goal |= i << (3 * i);
    }
    const heap: [number, any][] = [];
    const push = (d: number, s: number): void => {
        heap.push([d, s]);
        let i = heap.length - 1;
        while (i > 0) {
            const p = (i - 1) >> 1;
            if (heap[p][0] <= heap[i][0]) break;
            [heap[p], heap[i]] = [heap[i], heap[p]];
            i = p;
        }
    };
    const pop = (): [number, any] => {
        const top = heap[0], last = heap.pop()!;
        if (heap.length) {
            heap[0] = last;
            let i = 0;
            while (true) {
                const l = 2 * i + 1, r = l + 1;
                let m = i;
                if (l < heap.length && heap[l][0] < heap[m][0]) m = l;
                if (r < heap.length && heap[r][0] < heap[m][0]) m = r;
                if (m === i) break;
                [heap[m], heap[i]] = [heap[i], heap[m]];
                i = m;
            }
        }
        return top;
    };
    const dist = new Map<number, number>([[start, 0]]);
    push(0, start);
    while (heap.length) {
        const [d, s] = pop();
        if (s === goal) return d;
        if (d > dist.get(s)!) continue;
        for (let k = 0; k < pre.length; k++) {
            const t = flip(s, pre[k]);
            if (!dist.has(t) || d + cost[k] < dist.get(t)!) {
                dist.set(t, d + cost[k]);
                push(d + cost[k], t);
            }
        }
    }
    return -1;
}
