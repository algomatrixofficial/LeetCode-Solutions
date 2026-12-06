/*
Brute Force

int candyDistribution(int numAdults, int numChildren) {
    int adults[101], children[102];
    int na = numAdults, nc = numChildren + 1, ha = 0, hc = 0;
    for (int i = 0; i < na; i++) adults[i] = 0;
    for (int i = 0; i < nc; i++) children[i] = (i == nc - 1);
    for (int t = 0;; t += 5) {
        int forKids = 8, forAdults = 4;
        if (nc - hc < forKids) forAdults += forKids - (nc - hc);
        if (na - ha < forAdults) forKids += forAdults - (na - ha);
        for (int i = 0; i < forAdults && ha < na; i++) ha++;
        for (int i = 0; i < forKids && hc < nc; i++) {
            if (children[hc++] == 1) return t;
        }
    }
}
*/

/*
Better Approach

int candyDistribution(int numAdults, int numChildren) {
    int adults = numAdults, kids = numChildren + 1;
    for (int t = 0;; t += 5) {
        int extraKids = 4 - adults > 0 ? 4 - adults : 0;
        int extraAdults = 8 - kids > 0 ? 8 - kids : 0;
        int kidsGet = kids < 8 + extraKids ? kids : 8 + extraKids;
        int adultsGet = adults < 4 + extraAdults ? adults : 4 + extraAdults;
        if (kidsGet >= kids) return t;
        kids -= kidsGet;
        adults -= adultsGet;
    }
}
*/

int candyDistribution(int numAdults, int numChildren) {
    int kids = numChildren + 1;
    int byKids = (kids + 7) / 8, byAll = (kids + numAdults + 11) / 12;
    int bags = byKids < byAll ? byKids : byAll;
    return 5 * (bags - 1);
}
