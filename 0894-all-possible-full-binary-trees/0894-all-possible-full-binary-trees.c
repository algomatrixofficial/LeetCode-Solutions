/*
Brute Force

struct TreeNode* makeNode(struct TreeNode* l, struct TreeNode* r) {
    struct TreeNode* t = malloc(sizeof(struct TreeNode));
    t->val = 0;
    t->left = l;
    t->right = r;
    return t;
}

struct TreeNode** allPossibleFBT(int n, int* returnSize) {
    *returnSize = 0;
    if (n % 2 == 0) return NULL;
    if (n == 1) {
        struct TreeNode** one = malloc(sizeof(struct TreeNode*));
        one[0] = makeNode(NULL, NULL);
        *returnSize = 1;
        return one;
    }
    int cap = 16, size = 0;
    struct TreeNode** res = malloc(sizeof(struct TreeNode*) * cap);
    for (int left = 1; left < n; left += 2) {
        int ls, rs;
        struct TreeNode** L = allPossibleFBT(left, &ls);
        struct TreeNode** R = allPossibleFBT(n - 1 - left, &rs);
        for (int i = 0; i < ls; i++)
            for (int j = 0; j < rs; j++) {
                if (size == cap) {
                    cap *= 2;
                    res = realloc(res, sizeof(struct TreeNode*) * cap);
                }
                res[size++] = makeNode(L[i], R[j]);
            }
        free(L);
        free(R);
    }
    *returnSize = size;
    return res;
}
*/

/*
Better Approach

struct TreeNode* makeNode(struct TreeNode* l, struct TreeNode* r) {
    struct TreeNode* t = malloc(sizeof(struct TreeNode));
    t->val = 0;
    t->left = l;
    t->right = r;
    return t;
}

struct TreeNode** memo[21];
int memoSize[21];

struct TreeNode** build(int n, int* size) {
    if (memo[n]) {
        *size = memoSize[n];
        return memo[n];
    }
    int cap = 1, cnt = 0;
    struct TreeNode** res = malloc(sizeof(struct TreeNode*) * cap);
    if (n == 1) res[cnt++] = makeNode(NULL, NULL);
    for (int left = 1; left < n; left += 2) {
        int ls, rs;
        struct TreeNode** L = build(left, &ls);
        struct TreeNode** R = build(n - 1 - left, &rs);
        for (int i = 0; i < ls; i++)
            for (int j = 0; j < rs; j++) {
                if (cnt == cap) {
                    cap *= 2;
                    res = realloc(res, sizeof(struct TreeNode*) * cap);
                }
                res[cnt++] = makeNode(L[i], R[j]);
            }
    }
    memo[n] = res;
    memoSize[n] = cnt;
    *size = cnt;
    return res;
}

struct TreeNode** allPossibleFBT(int n, int* returnSize) {
    *returnSize = 0;
    if (n % 2 == 0) return NULL;
    for (int i = 0; i <= 20; i++) memo[i] = NULL;
    int size;
    struct TreeNode** res = build(n, &size);
    struct TreeNode** out = malloc(sizeof(struct TreeNode*) * size);
    for (int i = 0; i < size; i++) out[i] = res[i];
    *returnSize = size;
    return out;
}
*/

struct TreeNode* makeNode(struct TreeNode* l, struct TreeNode* r) {
    struct TreeNode* t = malloc(sizeof(struct TreeNode));
    t->val = 0;
    t->left = l;
    t->right = r;
    return t;
}

struct TreeNode** allPossibleFBT(int n, int* returnSize) {
    *returnSize = 0;
    if (n % 2 == 0) return NULL;
    struct TreeNode*** dp = calloc(n + 1, sizeof(struct TreeNode**));
    int* cnt = calloc(n + 1, sizeof(int));
    dp[1] = malloc(sizeof(struct TreeNode*));
    dp[1][0] = makeNode(NULL, NULL);
    cnt[1] = 1;
    for (int size = 3; size <= n; size += 2) {
        int total = 0;
        for (int left = 1; left < size; left += 2) total += cnt[left] * cnt[size - 1 - left];
        dp[size] = malloc(sizeof(struct TreeNode*) * total);
        for (int left = 1; left < size; left += 2)
            for (int i = 0; i < cnt[left]; i++)
                for (int j = 0; j < cnt[size - 1 - left]; j++)
                    dp[size][cnt[size]++] = makeNode(dp[left][i], dp[size - 1 - left][j]);
    }
    *returnSize = cnt[n];
    struct TreeNode** res = dp[n];
    free(dp);
    free(cnt);
    return res;
}
