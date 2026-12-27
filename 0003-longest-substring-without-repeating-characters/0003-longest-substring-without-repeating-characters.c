/*
Brute Force

int lengthOfLongestSubstring(char* s) {
    int n = strlen(s), longest = 0;
    for (int left = 0; left < n; left++) {
        bool seen[128] = {false};
        for (int right = left; right < n; right++) {
            if (seen[(int)s[right]]) break;
            seen[(int)s[right]] = true;
            if (right - left + 1 > longest) longest = right - left + 1;
        }
    }
    return longest;
}
*/

/*
Better Approach

int lengthOfLongestSubstring(char* s) {
    bool seen[128] = {false};
    int n = strlen(s), left = 0, longest = 0;
    for (int right = 0; right < n; right++) {
        while (seen[(int)s[right]]) {
            seen[(int)s[left]] = false;
            left++;
        }
        seen[(int)s[right]] = true;
        if (right - left + 1 > longest) longest = right - left + 1;
    }
    return longest;
}
*/

int lengthOfLongestSubstring(char* s) {
    int last[128];
    for (int i = 0; i < 128; i++) last[i] = -1;
    int left = 0, longest = 0;
    for (int right = 0; s[right]; right++) {
        int c = s[right];
        if (last[c] >= left) left = last[c] + 1;
        last[c] = right;
        if (right - left + 1 > longest) longest = right - left + 1;
    }
    return longest;
}
