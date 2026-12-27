/*
Brute Force

func findPermutationDifference(s string, t string) int64 {
    n := len(s)
    used := make([]bool, n)
    var total int64
    for i := 0; i < n; i++ {
        for j := 0; j < n; j++ {
            if !used[j] && t[j] == s[i] {
                used[j] = true
                if i > j {
                    total += int64(i - j)
                } else {
                    total += int64(j - i)
                }
                break
            }
        }
    }
    return total
}
*/

func findPermutationDifference(s string, t string) int64 {
    n := len(s)
    pos := make([][]int, 26)
    for j := 0; j < n; j++ {
        pos[t[j]-'a'] = append(pos[t[j]-'a'], j)
    }
    ptr := make([]int, 26)
    var total int64
    for i := 0; i < n; i++ {
        c := s[i] - 'a'
        j := pos[c][ptr[c]]
        ptr[c]++
        if i > j {
            total += int64(i - j)
        } else {
            total += int64(j - i)
        }
    }
    return total
}
