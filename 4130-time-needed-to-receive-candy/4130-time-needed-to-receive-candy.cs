/*
Brute Force

public class Solution {
    public int CandyDistribution(int numAdults, int numChildren) {
        var adults = new Queue<int>();
        var children = new Queue<int>();
        for (int i = 0; i < numAdults; i++) adults.Enqueue(0);
        for (int i = 0; i < numChildren; i++) children.Enqueue(0);
        children.Enqueue(1);
        for (int t = 0;; t += 5) {
            int forKids = 8, forAdults = 4;
            if (children.Count < forKids) forAdults += forKids - children.Count;
            if (adults.Count < forAdults) forKids += forAdults - adults.Count;
            for (int i = 0; i < forAdults && adults.Count > 0; i++) adults.Dequeue();
            for (int i = 0; i < forKids && children.Count > 0; i++) {
                if (children.Dequeue() == 1) return t;
            }
        }
    }
}
*/

/*
Better Approach

public class Solution {
    public int CandyDistribution(int numAdults, int numChildren) {
        int adults = numAdults, kids = numChildren + 1;
        for (int t = 0;; t += 5) {
            int kidsGet = Math.Min(kids, 8 + Math.Max(0, 4 - adults));
            int adultsGet = Math.Min(adults, 4 + Math.Max(0, 8 - kids));
            if (kidsGet >= kids) return t;
            kids -= kidsGet;
            adults -= adultsGet;
        }
    }
}
*/

public class Solution {
    public int CandyDistribution(int numAdults, int numChildren) {
        int kids = numChildren + 1;
        int bags = Math.Min((kids + 7) / 8, (kids + numAdults + 11) / 12);
        return 5 * (bags - 1);
    }
}
