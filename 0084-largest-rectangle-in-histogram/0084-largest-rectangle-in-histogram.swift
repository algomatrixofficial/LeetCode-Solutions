/*
Brute Force

class Solution {
    func largestRectangleArea(_ heights: [Int]) -> Int {
        let n = heights.count
        var best = 0
        for i in 0..<n {
            var h = Int.max
            for j in i..<n {
                h = min(h, heights[j])
                best = max(best, h * (j - i + 1))
            }
        }
        return best
    }
}
*/

/*
Better Approach

class Solution {
    func largestRectangleArea(_ heights: [Int]) -> Int {
        let n = heights.count
        var left = [Int](repeating: -1, count: n), right = [Int](repeating: n, count: n)
        var st = [Int]()
        for i in 0..<n {
            while let t = st.last, heights[t] >= heights[i] { st.removeLast() }
            left[i] = st.last ?? -1
            st.append(i)
        }
        st.removeAll()
        for i in stride(from: n - 1, through: 0, by: -1) {
            while let t = st.last, heights[t] >= heights[i] { st.removeLast() }
            right[i] = st.last ?? n
            st.append(i)
        }
        var best = 0
        for i in 0..<n { best = max(best, heights[i] * (right[i] - left[i] - 1)) }
        return best
    }
}
*/

class Solution {
    func largestRectangleArea(_ heights: [Int]) -> Int {
        let n = heights.count
        var best = 0
        var st = [Int]()
        for i in 0...n {
            let cur = i == n ? 0 : heights[i]
            while let t = st.last, heights[t] >= cur {
                st.removeLast()
                let left = st.last ?? -1
                best = max(best, heights[t] * (i - left - 1))
            }
            st.append(i)
        }
        return best
    }
}
