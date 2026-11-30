/*
Brute Force

func diffWaysToCompute(expression string) []int {
    res := []int{}
    for i, c := range expression {
        if c == '+' || c == '-' || c == '*' {
            for _, a := range diffWaysToCompute(expression[:i]) {
                for _, b := range diffWaysToCompute(expression[i+1:]) {
                    switch c {
                    case '+':
                        res = append(res, a+b)
                    case '-':
                        res = append(res, a-b)
                    default:
                        res = append(res, a*b)
                    }
                }
            }
        }
    }
    if len(res) == 0 {
        v, _ := strconv.Atoi(expression)
        res = append(res, v)
    }
    return res
}
*/

/*
Better Approach

func diffWaysToCompute(expression string) []int {
    memo := map[string][]int{}
    var solve func(e string) []int
    solve = func(e string) []int {
        if v, ok := memo[e]; ok {
            return v
        }
        res := []int{}
        for i, c := range e {
            if c == '+' || c == '-' || c == '*' {
                for _, a := range solve(e[:i]) {
                    for _, b := range solve(e[i+1:]) {
                        switch c {
                        case '+':
                            res = append(res, a+b)
                        case '-':
                            res = append(res, a-b)
                        default:
                            res = append(res, a*b)
                        }
                    }
                }
            }
        }
        if len(res) == 0 {
            v, _ := strconv.Atoi(e)
            res = append(res, v)
        }
        memo[e] = res
        return res
    }
    return solve(expression)
}
*/

func diffWaysToCompute(expression string) []int {
    nums := []int{}
    ops := []byte{}
    num := 0
    for i := 0; i < len(expression); i++ {
        c := expression[i]
        if c >= '0' && c <= '9' {
            num = num*10 + int(c-'0')
        } else {
            nums = append(nums, num)
            ops = append(ops, c)
            num = 0
        }
    }
    nums = append(nums, num)
    n := len(nums)
    dp := make([][][]int, n)
    for i := range dp {
        dp[i] = make([][]int, n)
        dp[i][i] = []int{nums[i]}
    }
    for length := 2; length <= n; length++ {
        for i := 0; i+length-1 < n; i++ {
            j := i + length - 1
            for k := i; k < j; k++ {
                op := ops[k]
                for _, a := range dp[i][k] {
                    for _, b := range dp[k+1][j] {
                        switch op {
                        case '+':
                            dp[i][j] = append(dp[i][j], a+b)
                        case '-':
                            dp[i][j] = append(dp[i][j], a-b)
                        default:
                            dp[i][j] = append(dp[i][j], a*b)
                        }
                    }
                }
            }
        }
    }
    return dp[0][n-1]
}
