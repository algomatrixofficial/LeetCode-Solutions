/*
Brute Force

func maxLevel(x int, fastRate int, slowRate int, t int) int {
    level := x
    for level < 100 {
        cost := slowRate
        if level < 70 {
            cost = fastRate
        }
        if t < cost {
            break
        }
        t -= cost
        level++
    }
    return level
}
*/

func maxLevel(x int, fastRate int, slowRate int, t int) int {
    level := x
    if level < 70 {
        k := min(70-level, t/fastRate)
        level += k
        t -= k * fastRate
    }
    if level >= 70 {
        level += min(100-level, t/slowRate)
    }
    return level
}
