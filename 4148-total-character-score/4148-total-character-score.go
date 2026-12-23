/*
Brute Force

func calculateScore(word string, chars string, limits []int) int {
    score := 0
    for i := 0; i < len(chars); i++ {
        used := 0
        for k := 0; k < len(word); k++ {
            if word[k] == chars[i] && used < limits[i] {
                used++
                score++
            }
        }
    }
    return score
}
*/

func calculateScore(word string, chars string, limits []int) int {
    cnt := [26]int{}
    for k := 0; k < len(word); k++ {
        cnt[word[k]-'a']++
    }
    score := 0
    for i := 0; i < len(chars); i++ {
        score += min(cnt[chars[i]-'a'], limits[i])
    }
    return score
}
