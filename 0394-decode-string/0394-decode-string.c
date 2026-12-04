/*
Brute Force

char* decodeString(char* s) {
    char* cur = strdup(s);
    while (1) {
        char* close = strchr(cur, ']');
        if (!close) return cur;
        char* open = close;
        while (*open != '[') open--;
        char* start = open;
        while (start > cur && start[-1] >= '0' && start[-1] <= '9') start--;
        int k = atoi(start);
        int innerLen = close - open - 1;
        int prefix = start - cur;
        int suffix = strlen(close + 1);
        char* next = malloc(prefix + innerLen * k + suffix + 1);
        memcpy(next, cur, prefix);
        for (int t = 0; t < k; t++) memcpy(next + prefix + t * innerLen, open + 1, innerLen);
        memcpy(next + prefix + innerLen * k, close + 1, suffix + 1);
        free(cur);
        cur = next;
    }
}
*/

/*
Better Approach

char* decode(char* s, int* i) {
    int cap = 64, len = 0;
    char* res = malloc(cap);
    while (s[*i] && s[*i] != ']') {
        if (s[*i] >= '0' && s[*i] <= '9') {
            int k = 0;
            while (s[*i] >= '0' && s[*i] <= '9') k = k * 10 + (s[(*i)++] - '0');
            (*i)++;
            char* inner = decode(s, i);
            (*i)++;
            int il = strlen(inner);
            while (len + il * k + 1 > cap) {
                cap *= 2;
                res = realloc(res, cap);
            }
            for (int t = 0; t < k; t++) {
                memcpy(res + len, inner, il);
                len += il;
            }
            free(inner);
        } else {
            if (len + 2 > cap) {
                cap *= 2;
                res = realloc(res, cap);
            }
            res[len++] = s[(*i)++];
        }
    }
    res[len] = 0;
    return res;
}

char* decodeString(char* s) {
    int i = 0;
    return decode(s, &i);
}
*/

char* decodeString(char* s) {
    char* strs[35];
    int counts[35];
    int top = 0;
    int cap = 64, len = 0;
    char* cur = malloc(cap);
    cur[0] = 0;
    int k = 0;
    for (char* p = s; *p; p++) {
        char c = *p;
        if (c >= '0' && c <= '9') {
            k = k * 10 + (c - '0');
        } else if (c == '[') {
            counts[top] = k;
            strs[top++] = cur;
            k = 0;
            cap = 64;
            len = 0;
            cur = malloc(cap);
            cur[0] = 0;
        } else if (c == ']') {
            char* prev = strs[--top];
            int times = counts[top];
            int pl = strlen(prev);
            int total = pl + len * times;
            char* merged = malloc(total + 64);
            memcpy(merged, prev, pl);
            for (int t = 0; t < times; t++) memcpy(merged + pl + t * len, cur, len);
            merged[total] = 0;
            free(prev);
            free(cur);
            cur = merged;
            len = total;
            cap = total + 64;
        } else {
            if (len + 2 > cap) {
                cap *= 2;
                cur = realloc(cur, cap);
            }
            cur[len++] = c;
            cur[len] = 0;
        }
    }
    return cur;
}
