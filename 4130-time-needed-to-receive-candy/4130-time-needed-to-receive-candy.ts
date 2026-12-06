/*
Brute Force

function candyDistribution(numAdults: number, numChildren: number): number {
    const adults: number[] = new Array(numAdults).fill(0);
    const children: number[] = new Array(numChildren).fill(0).concat([1]);
    let a = 0, c = 0;
    for (let t = 0;; t += 5) {
        let forKids = 8, forAdults = 4;
        const leftKids = children.length - c, leftAdults = adults.length - a;
        if (leftKids < forKids) forAdults += forKids - leftKids;
        if (leftAdults < forAdults) forKids += forAdults - leftAdults;
        for (let i = 0; i < forAdults && a < adults.length; i++) a++;
        for (let i = 0; i < forKids && c < children.length; i++) {
            if (children[c++] === 1) return t;
        }
    }
}
*/

/*
Better Approach

function candyDistribution(numAdults: number, numChildren: number): number {
    let adults = numAdults, kids = numChildren + 1;
    for (let t = 0;; t += 5) {
        const kidsGet = Math.min(kids, 8 + Math.max(0, 4 - adults));
        const adultsGet = Math.min(adults, 4 + Math.max(0, 8 - kids));
        if (kidsGet >= kids) return t;
        kids -= kidsGet;
        adults -= adultsGet;
    }
}
*/

function candyDistribution(numAdults: number, numChildren: number): number {
    const kids = numChildren + 1;
    const bags = Math.min(Math.floor((kids + 7) / 8), Math.floor((kids + numAdults + 11) / 12));
    return 5 * (bags - 1);
}
