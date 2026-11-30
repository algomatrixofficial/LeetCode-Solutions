/*
Brute Force

int vals[] = {1000000000, 1000000, 1000, 100, 90, 80, 70, 60, 50, 40, 30, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1};
char* words[] = {"Billion", "Million", "Thousand", "Hundred", "Ninety", "Eighty", "Seventy", "Sixty", "Fifty", "Forty", "Thirty", "Twenty", "Nineteen", "Eighteen", "Seventeen", "Sixteen", "Fifteen", "Fourteen", "Thirteen", "Twelve", "Eleven", "Ten", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"};

void go(int n, char* out) {
    for (int i = 0; i < 31; i++) {
        if (n >= vals[i]) {
            if (vals[i] >= 100) {
                go(n / vals[i], out);
                strcat(out, " ");
            }
            strcat(out, words[i]);
            if (n % vals[i]) {
                strcat(out, " ");
                go(n % vals[i], out);
            }
            return;
        }
    }
}

char* numberToWords(int num) {
    char* out = calloc(512, 1);
    if (num == 0) {
        strcpy(out, "Zero");
        return out;
    }
    go(num, out);
    return out;
}
*/

/*
Better Approach

char* below20[] = {"", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"};
char* tens[] = {"", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"};

void helper(int n, char* out) {
    if (n == 0) return;
    if (n < 20) {
        strcat(out, below20[n]);
    } else if (n < 100) {
        strcat(out, tens[n / 10]);
        if (n % 10) {
            strcat(out, " ");
            strcat(out, below20[n % 10]);
        }
    } else {
        int v = n >= 1000000000 ? 1000000000 : n >= 1000000 ? 1000000 : n >= 1000 ? 1000 : 100;
        char* w = v == 1000000000 ? "Billion" : v == 1000000 ? "Million" : v == 1000 ? "Thousand" : "Hundred";
        helper(n / v, out);
        strcat(out, " ");
        strcat(out, w);
        if (n % v) {
            strcat(out, " ");
            helper(n % v, out);
        }
    }
}

char* numberToWords(int num) {
    char* out = calloc(512, 1);
    if (num == 0) strcpy(out, "Zero");
    else helper(num, out);
    return out;
}
*/

char* numberToWords(int num) {
    char* below20[] = {"", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"};
    char* tens[] = {"", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"};
    char* scales[] = {"", "Thousand", "Million", "Billion"};
    char* out = calloc(512, 1);
    if (num == 0) {
        strcpy(out, "Zero");
        return out;
    }
    char parts[4][128];
    int count = 0;
    for (int idx = 0; num > 0; idx++, num /= 1000) {
        int chunk = num % 1000;
        if (chunk == 0) continue;
        char* p = parts[count++];
        p[0] = 0;
        if (chunk >= 100) {
            strcat(p, below20[chunk / 100]);
            strcat(p, " Hundred");
        }
        int r = chunk % 100;
        if (r > 0) {
            if (p[0]) strcat(p, " ");
            if (r >= 20) {
                strcat(p, tens[r / 10]);
                if (r % 10) {
                    strcat(p, " ");
                    strcat(p, below20[r % 10]);
                }
            } else {
                strcat(p, below20[r]);
            }
        }
        if (idx > 0) {
            strcat(p, " ");
            strcat(p, scales[idx]);
        }
    }
    for (int i = count - 1; i >= 0; i--) {
        if (out[0]) strcat(out, " ");
        strcat(out, parts[i]);
    }
    return out;
}
