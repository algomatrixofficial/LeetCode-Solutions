/*
Brute Force

function maxLevel(x: number, fastRate: number, slowRate: number, t: number): number {
    let level = x;
    while (level < 100) {
        const cost = level < 70 ? fastRate : slowRate;
        if (t < cost) break;
        t -= cost;
        level++;
    }
    return level;
}
*/

function maxLevel(x: number, fastRate: number, slowRate: number, t: number): number {
    let level = x;
    if (level < 70) {
        const k = Math.min(70 - level, Math.floor(t / fastRate));
        level += k;
        t -= k * fastRate;
    }
    if (level >= 70) level += Math.min(100 - level, Math.floor(t / slowRate));
    return level;
}
