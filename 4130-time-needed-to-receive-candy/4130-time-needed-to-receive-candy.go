/*
Brute Force

func candyDistribution(numAdults int, numChildren int) int {
    adults := make([]int, numAdults)
    children := make([]int, numChildren+1)
    children[numChildren] = 1
    for t := 0; ; t += 5 {
        forKids, forAdults := 8, 4
        if len(children) < forKids {
            forAdults += forKids - len(children)
        }
        if len(adults) < forAdults {
            forKids += forAdults - len(adults)
        }
        for i := 0; i < forAdults && len(adults) > 0; i++ {
            adults = adults[1:]
        }
        for i := 0; i < forKids && len(children) > 0; i++ {
            if children[0] == 1 {
                return t
            }
            children = children[1:]
        }
    }
}
*/

/*
Better Approach

func candyDistribution(numAdults int, numChildren int) int {
    adults, kids := numAdults, numChildren+1
    for t := 0; ; t += 5 {
        kidsGet := min(kids, 8+max(0, 4-adults))
        adultsGet := min(adults, 4+max(0, 8-kids))
        if kidsGet >= kids {
            return t
        }
        kids -= kidsGet
        adults -= adultsGet
    }
}
*/

func candyDistribution(numAdults int, numChildren int) int {
    kids := numChildren + 1
    bags := min((kids+7)/8, (kids+numAdults+11)/12)
    return 5 * (bags - 1)
}
