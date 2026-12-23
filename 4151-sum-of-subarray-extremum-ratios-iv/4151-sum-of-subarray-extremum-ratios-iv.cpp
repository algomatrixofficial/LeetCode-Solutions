/*
Brute Force

class Solution {
public:
    long long extremumRatioSum(vector<int>& nums) {
        int n = nums.size();
        long long total = 0;
        for (int i = 0; i < n; i++) {
            int mx = nums[i], mn = nums[i];
            for (int j = i; j < n; j++) {
                mx = max(mx, nums[j]);
                mn = min(mn, nums[j]);
                total += mx / mn;
            }
        }
        return total;
    }
};
*/

class Solution {
public:
    long long extremumRatioSum(vector<int>& a) {
        int n = a.size();
        vector<vector<int>> sp{a};
        for (int j = 1; (1 << j) <= n; j++) {
            vector<int>& prev = sp[j - 1];
            int h = 1 << (j - 1);
            vector<int> cur(n - (1 << j) + 1);
            for (int i = 0; i < (int)cur.size(); i++) cur[i] = max(prev[i], prev[i + h]);
            sp.push_back(cur);
        }
        auto rmax = [&](int l, int r) {
            int k = 31 - __builtin_clz(r - l + 1);
            return max(sp[k][l], sp[k][r - (1 << k) + 1]);
        };
        vector<int> pl(n, -1), nr(n, n), st;
        for (int i = 0; i < n; i++) {
            while (!st.empty() && a[st.back()] > a[i]) {
                nr[st.back()] = i;
                st.pop_back();
            }
            pl[i] = st.empty() ? -1 : st.back();
            st.push_back(i);
        }
        long long total = 0;
        for (int i = 0; i < n; i++) {
            long long v = a[i];
            int L = pl[i], R = nr[i];
            long long tot = (long long)(i - L) * (R - i);
            total += tot;
            long long lmax = i - 1 > L ? rmax(L + 1, i - 1) : 0;
            long long rmx = R - 1 > i ? rmax(i + 1, R - 1) : 0;
            long long top = max(lmax, rmx);
            int p = i - 1, q = i + 1;
            for (long long x = 2 * v; x <= top; x += v) {
                int lp = L, rq = R;
                if (x <= lmax) {
                    int b = 0;
                    while (p - (1 << b) + 1 > L && sp[b][p - (1 << b) + 1] < x) {
                        p -= 1 << b;
                        b++;
                    }
                    while (b > 0) {
                        b--;
                        int s = p - (1 << b) + 1;
                        if (s > L && sp[b][s] < x) p = s - 1;
                    }
                    lp = p;
                }
                if (x <= rmx) {
                    int b = 0;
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
                total += tot - (long long)(i - lp) * (rq - i);
            }
        }
        return total;
    }
};
