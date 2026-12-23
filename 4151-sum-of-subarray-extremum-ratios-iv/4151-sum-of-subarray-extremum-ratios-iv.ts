/*
Brute Force

function extremumRatioSum(nums: number[]): number {
    const n = nums.length;
    let total = 0;
    for (let i = 0; i < n; i++) {
        let mx = nums[i], mn = nums[i];
        for (let j = i; j < n; j++) {
            mx = Math.max(mx, nums[j]);
            mn = Math.min(mn, nums[j]);
            total += Math.floor(mx / mn);
        }
    }
    return total;
}
*/

function extremumRatioSum(a: number[]): number {
    const n = a.length;
    const sp: Int32Array[] = [Int32Array.from(a)];
    for (let j = 1; (1 << j) <= n; j++) {
        const prev = sp[j - 1], h = 1 << (j - 1);
        const cur = new Int32Array(n - (1 << j) + 1);
        for (let i = 0; i < cur.length; i++) cur[i] = Math.max(prev[i], prev[i + h]);
        sp.push(cur);
    }
    const rmax = (l: number, r: number): number => {
        const k = 31 - Math.clz32(r - l + 1);
        return Math.max(sp[k][l], sp[k][r - (1 << k) + 1]);
    };
    const pl = new Int32Array(n).fill(-1), nr = new Int32Array(n).fill(n), st: number[] = [];
    for (let i = 0; i < n; i++) {
        while (st.length && a[st[st.length - 1]] > a[i]) nr[st.pop()!] = i;
        pl[i] = st.length ? st[st.length - 1] : -1;
        st.push(i);
    }
    let total = 0;
    for (let i = 0; i < n; i++) {
        const v = a[i], L = pl[i], R = nr[i];
        const tot = (i - L) * (R - i);
        total += tot;
        const lmax = i - 1 > L ? rmax(L + 1, i - 1) : 0;
        const rmx = R - 1 > i ? rmax(i + 1, R - 1) : 0;
        const top = Math.max(lmax, rmx);
        let p = i - 1, q = i + 1;
        for (let x = 2 * v; x <= top; x += v) {
            let lp = L, rq = R;
            if (x <= lmax) {
                let b = 0;
                while (p - (1 << b) + 1 > L && sp[b][p - (1 << b) + 1] < x) {
                    p -= 1 << b;
                    b++;
                }
                while (b > 0) {
                    b--;
                    const s = p - (1 << b) + 1;
                    if (s > L && sp[b][s] < x) p = s - 1;
                }
                lp = p;
            }
            if (x <= rmx) {
                let b = 0;
                while (q + (1 << b) - 1 < R && sp[b][q] < x) {
                    q += 1 << b;
                    b++;
                }
                while (b > 0) {
                    b--;
                    if (q + (1 << b) - 1 < R && sp[b][q] < x) q += 1 << b;
                }
                rq = q;
            }
            total += tot - (i - lp) * (rq - i);
        }
    }
    return total;
}
