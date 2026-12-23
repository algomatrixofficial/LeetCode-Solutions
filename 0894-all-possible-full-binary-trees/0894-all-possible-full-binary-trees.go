/*
Brute Force

func allPossibleFBT(n int) []*TreeNode {
    if n%2 == 0 {
        return nil
    }
    if n == 1 {
        return []*TreeNode{{Val: 0}}
    }
    res := []*TreeNode{}
    for left := 1; left < n; left += 2 {
        for _, l := range allPossibleFBT(left) {
            for _, r := range allPossibleFBT(n - 1 - left) {
                res = append(res, &TreeNode{Val: 0, Left: l, Right: r})
            }
        }
    }
    return res
}
*/

/*
Better Approach

func allPossibleFBT(n int) []*TreeNode {
    memo := map[int][]*TreeNode{}
    var build func(k int) []*TreeNode
    build = func(k int) []*TreeNode {
        if k%2 == 0 {
            return nil
        }
        if k == 1 {
            return []*TreeNode{{Val: 0}}
        }
        if v, ok := memo[k]; ok {
            return v
        }
        res := []*TreeNode{}
        for left := 1; left < k; left += 2 {
            for _, l := range build(left) {
                for _, r := range build(k - 1 - left) {
                    res = append(res, &TreeNode{Val: 0, Left: l, Right: r})
                }
            }
        }
        memo[k] = res
        return res
    }
    return build(n)
}
*/

func allPossibleFBT(n int) []*TreeNode {
    if n%2 == 0 {
        return nil
    }
    dp := make([][]*TreeNode, n+1)
    dp[1] = []*TreeNode{{Val: 0}}
    for size := 3; size <= n; size += 2 {
        for left := 1; left < size; left += 2 {
            for _, l := range dp[left] {
                for _, r := range dp[size-1-left] {
                    dp[size] = append(dp[size], &TreeNode{Val: 0, Left: l, Right: r})
                }
            }
        }
    }
    return dp[n]
}
