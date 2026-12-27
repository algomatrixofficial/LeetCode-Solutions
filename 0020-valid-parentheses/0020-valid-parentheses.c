/*
Brute Force

bool isPair(char a, char b) {
    return (a == '(' && b == ')') || (a == '[' && b == ']') || (a == '{' && b == '}');
}

bool isValid(char* s) {
    int n = strlen(s);
    char* t = malloc(n + 1);
    strcpy(t, s);
    bool found = true;
    while (found) {
        found = false;
        for (int i = 0; i + 1 < n; i++) {
            if (isPair(t[i], t[i + 1])) {
                memmove(t + i, t + i + 2, n - i - 1);
                n -= 2;
                found = true;
                break;
            }
        }
    }
    free(t);
    return n == 0;
}
*/

/*
Better Approach

bool isValid(char* s) {
    int n = strlen(s), top = 0;
    char* stack = malloc(n + 1);
    for (int i = 0; i < n; i++) {
        char val = s[i];
        if (val == '(' || val == '[' || val == '{') stack[top++] = val;
        else {
            if (top == 0) {
                free(stack);
                return false;
            }
            char open = stack[--top];
            if (!((open == '(' && val == ')') || (open == '[' && val == ']') || (open == '{' && val == '}'))) {
                free(stack);
                return false;
            }
        }
    }
    free(stack);
    return top == 0;
}
*/

bool isValid(char* s) {
    int n = strlen(s), top = 0;
    if (n % 2 == 1) return false;
    char* stack = malloc(n + 1);
    bool ok = true;
    for (int i = 0; i < n && ok; i++) {
        char val = s[i];
        if (val == '(') stack[top++] = ')';
        else if (val == '[') stack[top++] = ']';
        else if (val == '{') stack[top++] = '}';
        else if (top == 0 || stack[--top] != val) ok = false;
    }
    free(stack);
    return ok && top == 0;
}
