/*
Brute Force

class Solution {
    func extremumRatioSum(_ nums: [Int]) -> Double {
        let n = nums.count
        var total = 0.0
        for i in 0..<n {
            var mx = nums[i], mn = nums[i]
            for j in i..<n {
                mx = max(mx, nums[j])
                mn = min(mn, nums[j])
                total += Double(mx) / Double(mn)
            }
        }
        return total
    }
}
*/

class Solution {
    var a = [Int]()

    func solve(_ lo: Int, _ hi: Int) -> Double {
        if lo == hi { return 1.0 }
        let mid = (lo + hi) / 2
        var res = solve(lo, mid) + solve(mid + 1, hi)
        let m = hi - mid
        var rmx = [Int](repeating: 0, count: m), rmn = [Int](repeating: 0, count: m)
        var pmx = [Double](repeating: 0, count: m + 1), pinv = pmx, prat = pmx
        var cx = 0, cn = Int.max
        for t in 0..<m {
            cx = max(cx, a[mid + 1 + t])
            cn = min(cn, a[mid + 1 + t])
            rmx[t] = cx
            rmn[t] = cn
            pmx[t + 1] = pmx[t] + Double(cx)
            pinv[t + 1] = pinv[t] + 1.0 / Double(cn)
            prat[t + 1] = prat[t] + Double(cx) / Double(cn)
        }
        var p1 = 0, p2 = 0, lx = 0, ln = Int.max
        for i in stride(from: mid, through: lo, by: -1) {
            lx = max(lx, a[i])
            ln = min(ln, a[i])
            while p1 < m && rmx[p1] <= lx { p1 += 1 }
            while p2 < m && rmn[p2] >= ln { p2 += 1 }
            let x = min(p1, p2), y = max(p1, p2)
            res += Double(x) * Double(lx) / Double(ln)
            res += p1 < p2 ? (pmx[y] - pmx[x]) / Double(ln) : Double(lx) * (pinv[y] - pinv[x])
            res += prat[m] - prat[y]
        }
        return res
    }

    func extremumRatioSum(_ nums: [Int]) -> Double {
        a = nums
        return solve(0, a.count - 1)
    }
}
