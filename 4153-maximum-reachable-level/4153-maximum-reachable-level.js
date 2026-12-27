/*
Brute Force

var maxLevel = function(x, fastRate, slowRate, t) {
    let level = x;
    while (level < 100) {
        const cost = level < 70 ? fastRate : slowRate;
        if (t < cost) break;
        t -= cost;
        level++;
    }
    return level;
};
*/

var maxLevel = function(x, fastRate, slowRate, t) {
    let level = x;
    if (level < 70) {
        const k = Math.min(70 - level, Math.floor(t / fastRate));
        level += k;
        t -= k * fastRate;
    }
    if (level >= 70) level += Math.min(100 - level, Math.floor(t / slowRate));
    return level;
};
