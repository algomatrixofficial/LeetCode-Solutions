/*
Brute Force

class Solution {
public:
    int candyDistribution(int numAdults, int numChildren) {
        deque<int> adults(numAdults, 0), children(numChildren + 1, 0);
        children.back() = 1;
        for (int t = 0;; t += 5) {
            int forKids = 8, forAdults = 4;
            if ((int)children.size() < forKids) forAdults += forKids - children.size();
            if ((int)adults.size() < forAdults) forKids += forAdults - adults.size();
            for (int i = 0; i < forAdults && !adults.empty(); i++) adults.pop_front();
            for (int i = 0; i < forKids && !children.empty(); i++) {
                if (children.front() == 1) return t;
                children.pop_front();
            }
        }
    }
};
*/

/*
Better Approach

class Solution {
public:
    int candyDistribution(int numAdults, int numChildren) {
        int adults = numAdults, kids = numChildren + 1;
        for (int t = 0;; t += 5) {
            int kidsGet = min(kids, 8 + max(0, 4 - adults));
            int adultsGet = min(adults, 4 + max(0, 8 - kids));
            if (kidsGet >= kids) return t;
            kids -= kidsGet;
            adults -= adultsGet;
        }
    }
};
*/

class Solution {
public:
    int candyDistribution(int numAdults, int numChildren) {
        int kids = numChildren + 1;
        int bags = min((kids + 7) / 8, (kids + numAdults + 11) / 12);
        return 5 * (bags - 1);
    }
};
