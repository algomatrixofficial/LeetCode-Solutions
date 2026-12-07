/*
Brute Force

function minOperations(nums: number[]): number {
    let a = [...nums];
    const n = a.length;
    let ops = 0;
    while (true) {
        let i = 0;
        while (i < Math.floor(n / 2) && a[i] === a[n - 1 - i]) i++;
        if (i === Math.floor(n / 2)) return ops;
        const x = a[i], y = a[n - 1 - i];
        a = a.map(v => v === x ? y : v);
        ops++;
    }
}
*/

/*
Better Approach

function minOperations(nums: number[]): number {
    const n = nums.length;
    const adj = new Map<number, number[]>();
    for (let i = 0; i < Math.floor(n / 2); i++) {
        const x = nums[i], y = nums[n - 1 - i];
        if (x === y) continue;
        if (!adj.has(x)) adj.set(x, []);
        if (!adj.has(y)) adj.set(y, []);
        adj.get(x)!.push(y);
        adj.get(y)!.push(x);
    }
    const seen = new Set<number>();
    let ops = 0;
    for (const start of adj.keys()) {
        if (seen.has(start)) continue;
        seen.add(start);
        const stack = [start];
        let size = 0;
        while (stack.length) {
            const v = stack.pop()!;
            size++;
            for (const w of adj.get(v)!)
                if (!seen.has(w)) {
                    seen.add(w);
                    stack.push(w);
                }
        }
        ops += size - 1;
    }
    return ops;
}
*/

function minOperations(nums: number[]): number {
    const parent = new Map<number, number>();
    const find = (x: number): number => {
        if (!parent.has(x)) parent.set(x, x);
        while (parent.get(x) !== x) {
            parent.set(x, parent.get(parent.get(x)!)!);
            x = parent.get(x)!;
        }
        return x;
    };
    const n = nums.length;
    let ops = 0;
    for (let i = 0; i < Math.floor(n / 2); i++) {
        const a = find(nums[i]), b = find(nums[n - 1 - i]);
        if (a !== b) {
            parent.set(a, b);
            ops++;
        }
    }
    return ops;
}
