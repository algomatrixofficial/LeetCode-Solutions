/*
Brute Force

class Solution {
public:
    double extremumRatioSum(vector<int>& nums) {
        int n = nums.size();
        double total = 0;
        for (int i = 0; i < n; i++) {
            int mx = nums[i], mn = nums[i];
            for (int j = i; j < n; j++) {
                mx = max(mx, nums[j]);
                mn = min(mn, nums[j]);
                total += (double)mx / mn;
            }
        }
        return total;
    }
};
*/

class Solution {
    vector<int> a;

    double solve(int lo, int hi) {
        if (lo == hi) return 1.0;
        int mid = (lo + hi) / 2;
        double res = solve(lo, mid) + solve(mid + 1, hi);
        int m = hi - mid;
        vector<int> rmx(m), rmn(m);
        vector<double> pmx(m + 1, 0), pinv(m + 1, 0), prat(m + 1, 0);
        int cx = 0, cn = INT_MAX;
        for (int t = 0; t < m; t++) {
            cx = max(cx, a[mid + 1 + t]);
            cn = min(cn, a[mid + 1 + t]);
            rmx[t] = cx;
            rmn[t] = cn;
            pmx[t + 1] = pmx[t] + cx;
            pinv[t + 1] = pinv[t] + 1.0 / cn;
            prat[t + 1] = prat[t] + (double)cx / cn;
        }
        int p1 = 0, p2 = 0, lx = 0, ln = INT_MAX;
        for (int i = mid; i >= lo; i--) {
            lx = max(lx, a[i]);
            ln = min(ln, a[i]);
            while (p1 < m && rmx[p1] <= lx) p1++;
            while (p2 < m && rmn[p2] >= ln) p2++;
            int x = min(p1, p2), y = max(p1, p2);
            res += (double)x * lx / ln;
            if (p1 < p2) res += (pmx[y] - pmx[x]) / ln;
            else res += lx * (pinv[y] - pinv[x]);
            res += prat[m] - prat[y];
        }
        return res;
    }
public:
    double extremumRatioSum(vector<int>& nums) {
        a = nums;
        return solve(0, a.size() - 1);
    }
};
