/*
Brute Force

long long findPermutationDifference(char* s, char* t) {
    int n = strlen(s);
    char* used = calloc(n, 1);
    long long total = 0;
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            if (!used[j] && t[j] == s[i]) {
                used[j] = 1;
                total += i > j ? i - j : j - i;
                break;
            }
        }
    }
    free(used);
    return total;
}
*/

long long findPermutationDifference(char* s, char* t) {
    int n = strlen(s);
    int cnt[27] = {0}, fill[27], ptr[27];
    for (int j = 0; j < n; j++) cnt[t[j] - 'a' + 1]++;
    for (int c = 0; c < 26; c++) cnt[c + 1] += cnt[c];
    for (int c = 0; c < 27; c++) fill[c] = ptr[c] = cnt[c];
    int* pos = malloc(n * sizeof(int));
    for (int j = 0; j < n; j++) pos[fill[t[j] - 'a']++] = j;
    long long total = 0;
    for (int i = 0; i < n; i++) {
        int j = pos[ptr[s[i] - 'a']++];
        total += i > j ? i - j : j - i;
    }
    free(pos);
    return total;
}
