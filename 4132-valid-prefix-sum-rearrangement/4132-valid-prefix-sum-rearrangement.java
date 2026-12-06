/*
Brute Force

class Solution {
    int[] order;
    boolean[] used;

    boolean build(int[] nums, int pos, long sum, long k) {
        if (pos == nums.length) return true;
        for (int i = 0; i < nums.length; i++) {
            if (used[i] || sum + nums[i] == k) continue;
            used[i] = true;
            order[pos] = nums[i];
            if (build(nums, pos + 1, sum + nums[i], k)) return true;
            used[i] = false;
        }
        return false;
    }

    public int[] rearrangeArray(int[] nums, long k) {
        order = new int[nums.length];
        used = new boolean[nums.length];
        return build(nums, 0, 0, k) ? order : new int[0];
    }
}
*/

/*
Better Approach

class Solution {
    boolean valid(int[] a, long k) {
        long sum = 0;
        for (int x : a) {
            sum += x;
            if (sum == k) return false;
        }
        return true;
    }

    public int[] rearrangeArray(int[] nums, long k) {
        int[] a = nums.clone();
        Arrays.sort(a);
        if (valid(a, k)) return a;
        int n = a.length;
        for (int i = 0; i < n; i++)
            for (int j = i + 1; j < n; j++) {
                int t = a[i]; a[i] = a[j]; a[j] = t;
                if (valid(a, k)) return a;
                t = a[i]; a[i] = a[j]; a[j] = t;
            }
        for (int j = 0; j < n; j++) {
            int[] b = new int[n];
            int idx = 0;
            for (int t = 0; t < n; t++) if (t != j) b[idx++] = a[t];
            b[idx] = a[j];
            if (valid(b, k)) return b;
        }
        return new int[0];
    }
}
*/

class Solution {
    public int[] rearrangeArray(int[] nums, long k) {
        int[] a = nums.clone();
        Arrays.sort(a);
        int n = a.length;
        long sum = 0;
        for (int x : a) sum += x;
        if (sum == k) return new int[0];
        sum = 0;
        for (int i = 0; i < n; i++) {
            sum += a[i];
            if (sum > k) break;
            if (sum < k) continue;
            for (int j = i + 1; j < n; j++)
                if (a[j] != a[i]) {
                    int t = a[i]; a[i] = a[j]; a[j] = t;
                    return a;
                }
            for (int j = 0; j < i; j++)
                if (a[j] != a[i]) {
                    int v = a[j];
                    System.arraycopy(a, j + 1, a, j, n - j - 1);
                    a[n - 1] = v;
                    return a;
                }
            return new int[0];
        }
        return a;
    }
}
