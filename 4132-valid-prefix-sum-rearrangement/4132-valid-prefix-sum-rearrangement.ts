/*
Brute Force

function rearrangeArray(nums: number[], k: number): number[] {
    const n = nums.length;
    const used = new Array(n).fill(false);
    const order: number[] = [];
    const build = (sum: number): boolean => {
        if (order.length === n) return true;
        for (let i = 0; i < n; i++) {
            if (used[i] || sum + nums[i] === k) continue;
            used[i] = true;
            order.push(nums[i]);
            if (build(sum + nums[i])) return true;
            order.pop();
            used[i] = false;
        }
        return false;
    };
    return build(0) ? order : [];
}
*/

/*
Better Approach

function rearrangeArray(nums: number[], k: number): number[] {
    const valid = (a: number[]): boolean => {
        let sum = 0;
        for (const x of a) {
            sum += x;
            if (sum === k) return false;
        }
        return true;
    };
    const a = [...nums].sort((x, y) => x - y);
    if (valid(a)) return a;
    const n = a.length;
    for (let i = 0; i < n; i++)
        for (let j = i + 1; j < n; j++) {
            [a[i], a[j]] = [a[j], a[i]];
            if (valid(a)) return a;
            [a[i], a[j]] = [a[j], a[i]];
        }
    for (let j = 0; j < n; j++) {
        const b = [...a.slice(0, j), ...a.slice(j + 1), a[j]];
        if (valid(b)) return b;
    }
    return [];
}
*/

function rearrangeArray(nums: number[], k: number): number[] {
    const a = [...nums].sort((x, y) => x - y);
    const n = a.length;
    let sum = a.reduce((x, y) => x + y, 0);
    if (sum === k) return [];
    sum = 0;
    for (let i = 0; i < n; i++) {
        sum += a[i];
        if (sum > k) break;
        if (sum < k) continue;
        for (let j = i + 1; j < n; j++)
            if (a[j] !== a[i]) {
                [a[i], a[j]] = [a[j], a[i]];
                return a;
            }
        for (let j = 0; j < i; j++)
            if (a[j] !== a[i]) {
                const v = a[j];
                a.splice(j, 1);
                a.push(v);
                return a;
            }
        return [];
    }
    return a;
}
