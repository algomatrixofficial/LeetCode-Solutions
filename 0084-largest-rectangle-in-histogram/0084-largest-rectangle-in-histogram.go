/*
Brute Force

func largestRectangleArea(heights []int) int {
    n, best := len(heights), 0
    for i := 0; i < n; i++ {
        h := heights[i]
        for j := i; j < n; j++ {
            h = min(h, heights[j])
            best = max(best, h*(j-i+1))
        }
    }
    return best
}
*/

/*
Better Approach

func largestRectangleArea(heights []int) int {
    n := len(heights)
    left, right := make([]int, n), make([]int, n)
    st := []int{}
    for i := 0; i < n; i++ {
        for len(st) > 0 && heights[st[len(st)-1]] >= heights[i] {
            st = st[:len(st)-1]
        }
        if len(st) == 0 {
            left[i] = -1
        } else {
            left[i] = st[len(st)-1]
        }
        st = append(st, i)
    }
    st = st[:0]
    for i := n - 1; i >= 0; i-- {
        for len(st) > 0 && heights[st[len(st)-1]] >= heights[i] {
            st = st[:len(st)-1]
        }
        if len(st) == 0 {
            right[i] = n
        } else {
            right[i] = st[len(st)-1]
        }
        st = append(st, i)
    }
    best := 0
    for i := 0; i < n; i++ {
        best = max(best, heights[i]*(right[i]-left[i]-1))
    }
    return best
}
*/

func largestRectangleArea(heights []int) int {
    n, best := len(heights), 0
    st := []int{}
    for i := 0; i <= n; i++ {
        cur := 0
        if i < n {
            cur = heights[i]
        }
        for len(st) > 0 && heights[st[len(st)-1]] >= cur {
            h := heights[st[len(st)-1]]
            st = st[:len(st)-1]
            left := -1
            if len(st) > 0 {
                left = st[len(st)-1]
            }
            best = max(best, h*(i-left-1))
        }
        st = append(st, i)
    }
    return best
}
