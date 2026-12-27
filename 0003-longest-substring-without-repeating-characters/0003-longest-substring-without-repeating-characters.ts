/*
Brute Force

function lengthOfLongestSubstring(s: string): number {
    let longest = 0;
    for (let left = 0; left < s.length; left++) {
        const seen = new Set<string>();
        for (let right = left; right < s.length; right++) {
            if (seen.has(s[right])) break;
            seen.add(s[right]);
            longest = Math.max(longest, right - left + 1);
        }
    }
    return longest;
}
*/

/*
Better Approach

function lengthOfLongestSubstring(s: string): number {
    const seen = new Set<string>();
    let left = 0, longest = 0;
    for (let right = 0; right < s.length; right++) {
        while (seen.has(s[right])) {
            seen.delete(s[left]);
            left++;
        }
        seen.add(s[right]);
        longest = Math.max(longest, right - left + 1);
    }
    return longest;
}
*/

function lengthOfLongestSubstring(s: string): number {
    const last: number[] = new Array(128).fill(-1);
    let left = 0, longest = 0;
    for (let right = 0; right < s.length; right++) {
        const c = s.charCodeAt(right);
        if (last[c] >= left) left = last[c] + 1;
        last[c] = right;
        longest = Math.max(longest, right - left + 1);
    }
    return longest;
}
