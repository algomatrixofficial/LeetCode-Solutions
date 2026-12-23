/*
Brute Force

function allPossibleFBT(n: number): Array<TreeNode | null> {
    if (n % 2 === 0) return [];
    if (n === 1) return [new TreeNode(0)];
    const res: Array<TreeNode | null> = [];
    for (let left = 1; left < n; left += 2) {
        for (const l of allPossibleFBT(left))
            for (const r of allPossibleFBT(n - 1 - left))
                res.push(new TreeNode(0, l, r));
    }
    return res;
};
*/

/*
Better Approach

function allPossibleFBT(n: number): Array<TreeNode | null> {
    const memo = new Map<number, Array<TreeNode | null>>();
    const build = (k: number): Array<TreeNode | null> => {
        if (k % 2 === 0) return [];
        if (k === 1) return [new TreeNode(0)];
        const cached = memo.get(k);
        if (cached) return cached;
        const res: Array<TreeNode | null> = [];
        for (let left = 1; left < k; left += 2) {
            for (const l of build(left))
                for (const r of build(k - 1 - left))
                    res.push(new TreeNode(0, l, r));
        }
        memo.set(k, res);
        return res;
    };
    return build(n);
};
*/

function allPossibleFBT(n: number): Array<TreeNode | null> {
    if (n % 2 === 0) return [];
    const dp: Array<Array<TreeNode | null>> = Array.from({ length: n + 1 }, () => []);
    dp[1] = [new TreeNode(0)];
    for (let size = 3; size <= n; size += 2) {
        for (let left = 1; left < size; left += 2) {
            for (const l of dp[left])
                for (const r of dp[size - 1 - left])
                    dp[size].push(new TreeNode(0, l, r));
        }
    }
    return dp[n];
};
