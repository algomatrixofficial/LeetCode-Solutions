/*
Brute Force

class Solution {
    int gcd(int a, int b) {
        while (b != 0) {
            int t = a % b;
            a = b;
            b = t;
        }
        return a;
    }

    public long countSubarrays(int[] nums) {
        int n = nums.length;
        long count = 0;
        for (int i = 0; i < n; i++) {
            int a = nums[i], g = nums[i];
            for (int j = i; j < n; j++) {
                a &= nums[j];
                g = gcd(g, nums[j]);
                if (a == g) count++;
            }
        }
        return count;
    }
}
*/

class Solution {
    int gcd(int a, int b) {
        while (b != 0) {
            int t = a % b;
            a = b;
            b = t;
        }
        return a;
    }

    public long countSubarrays(int[] nums) {
        int cap = 70;
        int[] ga = new int[cap], gg = new int[cap], glo = new int[cap], ghi = new int[cap];
        int[] na = new int[cap], ng = new int[cap], nlo = new int[cap], nhi = new int[cap];
        int size = 0;
        long count = 0;
        for (int j = 0; j < nums.length; j++) {
            int x = nums[j], m = 0;
            for (int k = 0; k < size; k++) {
                int a = ga[k] & x, g = gcd(gg[k], x);
                if (m > 0 && na[m - 1] == a && ng[m - 1] == g) nhi[m - 1] = ghi[k];
                else {
                    na[m] = a;
                    ng[m] = g;
                    nlo[m] = glo[k];
                    nhi[m] = ghi[k];
                    m++;
                }
            }
            if (m > 0 && na[m - 1] == x && ng[m - 1] == x) nhi[m - 1] = j;
            else {
                na[m] = x;
                ng[m] = x;
                nlo[m] = j;
                nhi[m] = j;
                m++;
            }
            int[] t;
            t = ga; ga = na; na = t;
            t = gg; gg = ng; ng = t;
            t = glo; glo = nlo; nlo = t;
            t = ghi; ghi = nhi; nhi = t;
            size = m;
            for (int k = 0; k < size; k++)
                if (ga[k] == gg[k]) count += ghi[k] - glo[k] + 1;
        }
        return count;
    }
}
