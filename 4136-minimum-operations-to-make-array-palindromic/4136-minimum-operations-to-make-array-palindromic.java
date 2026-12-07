/*
Brute Force

class Solution {
    public int minOperations(int[] nums) {
        int[] a = nums.clone();
        int n = a.length, ops = 0;
        while (true) {
            int i = 0;
            while (i < n / 2 && a[i] == a[n - 1 - i]) i++;
            if (i == n / 2) return ops;
            int x = a[i], y = a[n - 1 - i];
            for (int j = 0; j < n; j++) if (a[j] == x) a[j] = y;
            ops++;
        }
    }
}
*/

/*
Better Approach

class Solution {
    public int minOperations(int[] nums) {
        int n = nums.length;
        Map<Integer, List<Integer>> adj = new HashMap<>();
        for (int i = 0; i < n / 2; i++) {
            int x = nums[i], y = nums[n - 1 - i];
            if (x == y) continue;
            adj.computeIfAbsent(x, k -> new ArrayList<>()).add(y);
            adj.computeIfAbsent(y, k -> new ArrayList<>()).add(x);
        }
        Set<Integer> seen = new HashSet<>();
        int ops = 0;
        for (int start : adj.keySet()) {
            if (seen.contains(start)) continue;
            int size = 0;
            Deque<Integer> stack = new ArrayDeque<>();
            stack.push(start);
            seen.add(start);
            while (!stack.isEmpty()) {
                int v = stack.pop();
                size++;
                for (int w : adj.get(v))
                    if (seen.add(w)) stack.push(w);
            }
            ops += size - 1;
        }
        return ops;
    }
}
*/

class Solution {
    Map<Integer, Integer> parent = new HashMap<>();

    int find(int x) {
        parent.putIfAbsent(x, x);
        while (parent.get(x) != x) {
            parent.put(x, parent.get(parent.get(x)));
            x = parent.get(x);
        }
        return x;
    }

    public int minOperations(int[] nums) {
        int n = nums.length, ops = 0;
        for (int i = 0; i < n / 2; i++) {
            int a = find(nums[i]), b = find(nums[n - 1 - i]);
            if (a != b) {
                parent.put(a, b);
                ops++;
            }
        }
        return ops;
    }
}
