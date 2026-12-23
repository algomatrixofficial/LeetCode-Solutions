/*
Brute Force

func searchMatrix(matrix [][]int, target int) bool {
    for _, row := range matrix {
        for _, v := range row {
            if v == target {
                return true
            }
        }
    }
    return false
}
*/

/*
Better Approach

func searchMatrix(matrix [][]int, target int) bool {
    for _, row := range matrix {
        lo, hi := 0, len(row)-1
        for lo <= hi {
            mid := lo + (hi-lo)/2
            if row[mid] == target {
                return true
            }
            if row[mid] < target {
                lo = mid + 1
            } else {
                hi = mid - 1
            }
        }
    }
    return false
}
*/

func searchMatrix(matrix [][]int, target int) bool {
    r, c := 0, len(matrix[0])-1
    for r < len(matrix) && c >= 0 {
        if matrix[r][c] == target {
            return true
        }
        if matrix[r][c] > target {
            c--
        } else {
            r++
        }
    }
    return false
}
