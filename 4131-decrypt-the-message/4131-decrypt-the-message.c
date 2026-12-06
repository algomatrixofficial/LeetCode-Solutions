/*
Brute Force

char* decryptMessage(char* s) {
    int n = strlen(s), len = 0;
    char* result = malloc(n + 1);
    for (int i = 0; i < n;) {
        int start = i;
        while (s[i] != '#') i++;
        int end = i++;
        long long key = 0;
        while (i < n && s[i] != ' ') key = key * 10 + (s[i++] - '0');
        key %= 26;
        if (len) result[len++] = ' ';
        for (int j = start; j < end; j++) {
            char c = s[j];
            for (long long step = 0; step < key; step++) c = c == 'a' ? 'z' : c - 1;
            result[len++] = c;
        }
        i++;
    }
    result[len] = 0;
    return result;
}
*/

/*
Better Approach

char* decryptMessage(char* s) {
    int n = strlen(s), len = 0;
    char* copy = strdup(s);
    char* result = malloc(n + 1);
    for (char* token = strtok(copy, " "); token; token = strtok(NULL, " ")) {
        char* hash = strchr(token, '#');
        int shift = atoll(hash + 1) % 26;
        if (len) result[len++] = ' ';
        for (char* c = token; c < hash; c++) result[len++] = 'a' + (*c - 'a' - shift + 26) % 26;
    }
    result[len] = 0;
    free(copy);
    return result;
}
*/

char* decryptMessage(char* s) {
    int n = strlen(s), len = 0, i = 0;
    char* result = malloc(n + 1);
    while (i < n) {
        int start = i;
        while (s[i] != '#') i++;
        int end = i++;
        int shift = 0;
        while (i < n && s[i] != ' ') shift = (shift * 10 + (s[i++] - '0')) % 26;
        if (len) result[len++] = ' ';
        for (int j = start; j < end; j++) result[len++] = 'a' + (s[j] - 'a' - shift + 26) % 26;
        i++;
    }
    result[len] = 0;
    return result;
}
