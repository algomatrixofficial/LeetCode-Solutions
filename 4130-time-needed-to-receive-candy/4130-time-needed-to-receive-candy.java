/*
Brute Force

class Solution {
    public int candyDistribution(int numAdults, int numChildren) {
        Deque<Integer> adults = new ArrayDeque<>(), children = new ArrayDeque<>();
        for (int i = 0; i < numAdults; i++) adults.add(0);
        for (int i = 0; i < numChildren; i++) children.add(0);
        children.add(1);
        for (int t = 0;; t += 5) {
            int forKids = 8, forAdults = 4;
            if (children.size() < forKids) forAdults += forKids - children.size();
            if (adults.size() < forAdults) forKids += forAdults - adults.size();
            for (int i = 0; i < forAdults && !adults.isEmpty(); i++) adults.poll();
            for (int i = 0; i < forKids && !children.isEmpty(); i++) {
                if (children.poll() == 1) return t;
            }
        }
    }
}
*/

/*
Better Approach

class Solution {
    public int candyDistribution(int numAdults, int numChildren) {
        int adults = numAdults, kids = numChildren + 1;
        for (int t = 0;; t += 5) {
            int kidsGet = Math.min(kids, 8 + Math.max(0, 4 - adults));
            int adultsGet = Math.min(adults, 4 + Math.max(0, 8 - kids));
            if (kidsGet >= kids) return t;
            kids -= kidsGet;
            adults -= adultsGet;
        }
    }
}
*/

class Solution {
    public int candyDistribution(int numAdults, int numChildren) {
        int kids = numChildren + 1;
        int bags = Math.min((kids + 7) / 8, (kids + numAdults + 11) / 12);
        return 5 * (bags - 1);
    }
}
