/*
Brute Force

func countGoodArrays(nums []int) int {
    const MOD = 1000000007
    var goRec func(i, prev int) int
    goRec = func(i, prev int) int {
        if i == len(nums) {
            return 1
        }
        total := 0
        for v := 1; v <= nums[i]; v++ {
            if i == 0 || (v-prev <= 1 && prev-v <= 1) {
                total = (total + goRec(i+1, v)) % MOD
            }
        }
        return total
    }
    return goRec(0, 0)
}
*/

func countGoodArrays(nums []int) int {
    const MOD = 1000000007
    dp := make([]int, 102)
    for v := 1; v <= nums[0]; v++ {
        dp[v] = 1
    }
    for i := 1; i < len(nums); i++ {
        nd := make([]int, 102)
        for v := 1; v <= nums[i]; v++ {
            nd[v] = (dp[v-1] + dp[v] + dp[v+1]) % MOD
        }
        dp = nd
    }
    total := 0
    for _, x := range dp {
        total = (total + x) % MOD
    }
    return total
}
