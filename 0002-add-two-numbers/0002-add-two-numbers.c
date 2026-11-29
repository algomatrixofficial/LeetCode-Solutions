/*
Brute Force

struct ListNode* addTwoNumbers(struct ListNode* l1, struct ListNode* l2) {
    int a[105], b[105], sum[106];
    int na = 0, nb = 0, ns = 0;
    for (struct ListNode* p = l1; p; p = p->next) a[na++] = p->val;
    for (struct ListNode* p = l2; p; p = p->next) b[nb++] = p->val;
    int carry = 0;
    int n = na > nb ? na : nb;
    for (int i = 0; i < n; i++) {
        int s = carry + (i < na ? a[i] : 0) + (i < nb ? b[i] : 0);
        sum[ns++] = s % 10;
        carry = s / 10;
    }
    if (carry) sum[ns++] = carry;
    struct ListNode dummy;
    dummy.next = NULL;
    struct ListNode* cur = &dummy;
    for (int i = 0; i < ns; i++) {
        struct ListNode* node = malloc(sizeof(struct ListNode));
        node->val = sum[i];
        node->next = NULL;
        cur->next = node;
        cur = node;
    }
    return dummy.next;
}
*/

/*
Better Approach

struct ListNode* add(struct ListNode* a, struct ListNode* b, int carry) {
    if (!a && !b && !carry) return NULL;
    int s = carry + (a ? a->val : 0) + (b ? b->val : 0);
    struct ListNode* node = malloc(sizeof(struct ListNode));
    node->val = s % 10;
    node->next = add(a ? a->next : NULL, b ? b->next : NULL, s / 10);
    return node;
}

struct ListNode* addTwoNumbers(struct ListNode* l1, struct ListNode* l2) {
    return add(l1, l2, 0);
}
*/

struct ListNode* addTwoNumbers(struct ListNode* l1, struct ListNode* l2) {
    struct ListNode dummy;
    dummy.next = NULL;
    struct ListNode* cur = &dummy;
    int carry = 0;
    while (l1 || l2 || carry) {
        int s = carry;
        if (l1) {
            s += l1->val;
            l1 = l1->next;
        }
        if (l2) {
            s += l2->val;
            l2 = l2->next;
        }
        struct ListNode* node = malloc(sizeof(struct ListNode));
        node->val = s % 10;
        node->next = NULL;
        cur->next = node;
        cur = node;
        carry = s / 10;
    }
    return dummy.next;
}
