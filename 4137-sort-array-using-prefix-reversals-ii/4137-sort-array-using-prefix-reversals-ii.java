/*
Brute Force

class Solution {
    public int sortArray(int[] nums, int[] pre, int[] cost) {
        int n = nums.length;
        int[] sorted = nums.clone();
        Arrays.sort(sorted);
        String start = Arrays.toString(nums), goal = Arrays.toString(sorted);
        Map<String, int[]> states = new HashMap<>();
        states.put(start, nums.clone());
        List<int[]> frontier = new ArrayList<>(List.of(nums.clone()));
        while (!frontier.isEmpty()) {
            List<int[]> nxt = new ArrayList<>();
            for (int[] s : frontier)
                for (int p : pre) {
                    int[] t = s.clone();
                    for (int i = 0, j = p - 1; i < j; i++, j--) { int x = t[i]; t[i] = t[j]; t[j] = x; }
                    if (states.putIfAbsent(Arrays.toString(t), t) == null) nxt.add(t);
                }
            frontier = nxt;
        }
        if (!states.containsKey(goal)) return -1;
        Map<String, Long> dist = new HashMap<>();
        for (String key : states.keySet()) dist.put(key, Long.MAX_VALUE);
        dist.put(start, 0L);
        boolean changed = true;
        while (changed) {
            changed = false;
            for (Map.Entry<String, int[]> e : states.entrySet()) {
                long d = dist.get(e.getKey());
                if (d == Long.MAX_VALUE) continue;
                for (int k = 0; k < pre.length; k++) {
                    int[] t = e.getValue().clone();
                    for (int i = 0, j = pre[k] - 1; i < j; i++, j--) { int x = t[i]; t[i] = t[j]; t[j] = x; }
                    String key = Arrays.toString(t);
                    if (d + cost[k] < dist.get(key)) {
                        dist.put(key, d + cost[k]);
                        changed = true;
                    }
                }
            }
        }
        return (int) (long) dist.get(goal);
    }
}
*/

/*
Better Approach

class Solution {
    public int sortArray(int[] nums, int[] pre, int[] cost) {
        int[] sorted = nums.clone();
        Arrays.sort(sorted);
        String goal = Arrays.toString(sorted);
        Map<String, Long> dist = new HashMap<>();
        PriorityQueue<Object[]> pq = new PriorityQueue<>((a, b) -> Long.compare((long) a[0], (long) b[0]));
        dist.put(Arrays.toString(nums), 0L);
        pq.add(new Object[]{0L, nums.clone()});
        while (!pq.isEmpty()) {
            Object[] top = pq.poll();
            long d = (long) top[0];
            int[] s = (int[]) top[1];
            String key = Arrays.toString(s);
            if (key.equals(goal)) return (int) d;
            if (d > dist.get(key)) continue;
            for (int k = 0; k < pre.length; k++) {
                int[] t = s.clone();
                for (int i = 0, j = pre[k] - 1; i < j; i++, j--) { int x = t[i]; t[i] = t[j]; t[j] = x; }
                String tk = Arrays.toString(t);
                if (d + cost[k] < dist.getOrDefault(tk, Long.MAX_VALUE)) {
                    dist.put(tk, d + cost[k]);
                    pq.add(new Object[]{d + cost[k], t});
                }
            }
        }
        return -1;
    }
}
*/

class Solution {
    int flip(int s, int p) {
        int low = s & ((1 << (3 * p)) - 1), res = s ^ low;
        for (int i = 0; i < p; i++) res |= ((low >> (3 * i)) & 7) << (3 * (p - 1 - i));
        return res;
    }

    public int sortArray(int[] nums, int[] pre, int[] cost) {
        int n = nums.length, start = 0, goal = 0;
        for (int i = 0; i < n; i++) {
            start |= nums[i] << (3 * i);
            goal |= i << (3 * i);
        }
        Map<Integer, Long> dist = new HashMap<>();
        PriorityQueue<long[]> pq = new PriorityQueue<>((a, b) -> Long.compare(a[0], b[0]));
        dist.put(start, 0L);
        pq.add(new long[]{0, start});
        while (!pq.isEmpty()) {
            long[] top = pq.poll();
            long d = top[0];
            int s = (int) top[1];
            if (s == goal) return (int) d;
            if (d > dist.get(s)) continue;
            for (int k = 0; k < pre.length; k++) {
                int t = flip(s, pre[k]);
                if (d + cost[k] < dist.getOrDefault(t, Long.MAX_VALUE)) {
                    dist.put(t, d + cost[k]);
                    pq.add(new long[]{d + cost[k], t});
                }
            }
        }
        return -1;
    }
}
