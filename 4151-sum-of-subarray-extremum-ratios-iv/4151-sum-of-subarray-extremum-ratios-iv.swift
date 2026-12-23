/*
Brute Force

class Solution {
    func extremumRatioSum(_ nums: [Int]) -> Int {
        let n = nums.count
        var total = 0
        for i in 0..<n {
            var mx = nums[i], mn = nums[i]
            for j in i..<n {
                mx = max(mx, nums[j])
                mn = min(mn, nums[j])
                total += mx / mn
            }
        }
        return total
    }
}
*/

class Solution {
    func extremumRatioSum(_ a: [Int]) -> Int {
        let n = a.count
        var sp = [a]
        var j = 1
        while (1 << j) <= n {
            let prev = sp[j - 1], h = 1 << (j - 1)
            sp.append((0..<(n - (1 << j) + 1)).map { max(prev[$0], prev[$0 + h]) })
            j += 1
        }
        func rmax(_ l: Int, _ r: Int) -> Int {
            let k = Int.bitWidth - 1 - (r - l + 1).leadingZeroBitCount
            return max(sp[k][l], sp[k][r - (1 << k) + 1])
        }
        var pl = [Int](repeating: -1, count: n), nr = [Int](repeating: n, count: n), st = [Int]()
        for i in 0..<n {
            while let t = st.last, a[t] > a[i] {
                nr[t] = i
                st.removeLast()
            }
            pl[i] = st.last ?? -1
            st.append(i)
        }
        var total = 0
        for i in 0..<n {
            let v = a[i], L = pl[i], R = nr[i]
            let tot = (i - L) * (R - i)
            total += tot
            let lmax = i - 1 > L ? rmax(L + 1, i - 1) : 0
            let rmx = R - 1 > i ? rmax(i + 1, R - 1) : 0
            let top = max(lmax, rmx)
            var p = i - 1, q = i + 1
            var x = 2 * v
            while x <= top {
                var lp = L, rq = R
                if x <= lmax {
                    var b = 0
                    while p - (1 << b) + 1 > L && sp[b][p - (1 << b) + 1] < x {
                        p -= 1 << b
                        b += 1
                    }
                    while b > 0 {
                        b -= 1
                        let s = p - (1 << b) + 1
                        if s > L && sp[b][s] < x { p = s - 1 }
                    }
                    lp = p
                }
                if x <= rmx {
                    var b = 0
                    while q + (1 << b) - 1 < R && sp[b][q] < x {
                        q += 1 << b
                        b += 1
                    }
                    while b > 0 {
                        b -= 1
                        if q + (1 << b) - 1 < R && sp[b][q] < x { q += 1 << b }
                    }
                    rq = q
                }
                total += tot - (i - lp) * (rq - i)
                x += v
            }
        }
        return total
    }
}
