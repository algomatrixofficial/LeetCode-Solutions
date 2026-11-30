/*
Brute Force

int parse(char* s, int* i) {
    int res = 0, sign = 1;
    while (s[*i]) {
        char c = s[*i];
        if (c >= '0' && c <= '9') {
            int num = 0;
            while (s[*i] >= '0' && s[*i] <= '9') num = num * 10 + (s[(*i)++] - '0');
            res += sign * num;
            continue;
        }
        if (c == '+') sign = 1;
        else if (c == '-') sign = -1;
        else if (c == '(') {
            (*i)++;
            res += sign * parse(s, i);
            continue;
        } else if (c == ')') {
            (*i)++;
            return res;
        }
        (*i)++;
    }
    return res;
}

int calculate(char* s) {
    int i = 0;
    return parse(s, &i);
}
*/

/*
Better Approach

int calculate(char* s) {
    int n = strlen(s);
    int* signs = malloc(sizeof(int) * (n + 1));
    int top = 0;
    signs[top++] = 1;
    int sign = 1, res = 0;
    for (int i = 0; i < n; i++) {
        char c = s[i];
        if (c == '+') sign = signs[top - 1];
        else if (c == '-') sign = -signs[top - 1];
        else if (c == '(') signs[top++] = sign;
        else if (c == ')') top--;
        else if (c >= '0' && c <= '9') {
            int num = 0;
            while (i < n && s[i] >= '0' && s[i] <= '9') num = num * 10 + (s[i++] - '0');
            i--;
            res += sign * num;
        }
    }
    free(signs);
    return res;
}
*/

int calculate(char* s) {
    int n = strlen(s);
    long long* st = malloc(sizeof(long long) * (2 * n + 2));
    int top = 0;
    long long res = 0, sign = 1, num = 0;
    for (int i = 0; i < n; i++) {
        char c = s[i];
        if (c >= '0' && c <= '9') {
            num = num * 10 + (c - '0');
        } else if (c == '+' || c == '-') {
            res += sign * num;
            num = 0;
            sign = c == '+' ? 1 : -1;
        } else if (c == '(') {
            st[top++] = res;
            st[top++] = sign;
            res = 0;
            sign = 1;
        } else if (c == ')') {
            res += sign * num;
            num = 0;
            res *= st[--top];
            res += st[--top];
        }
    }
    free(st);
    return res + sign * num;
}
