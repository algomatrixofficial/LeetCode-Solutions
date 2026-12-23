/*
Brute Force

function calculateScore(word: string, chars: string, limits: number[]): number {
    let score = 0;
    for (let i = 0; i < chars.length; i++) {
        let used = 0;
        for (const c of word)
            if (c === chars[i] && used < limits[i]) {
                used++;
                score++;
            }
    }
    return score;
}
*/

function calculateScore(word: string, chars: string, limits: number[]): number {
    const cnt: number[] = new Array(26).fill(0);
    for (const c of word) cnt[c.charCodeAt(0) - 97]++;
    let score = 0;
    for (let i = 0; i < chars.length; i++) score += Math.min(cnt[chars.charCodeAt(i) - 97], limits[i]);
    return score;
}
