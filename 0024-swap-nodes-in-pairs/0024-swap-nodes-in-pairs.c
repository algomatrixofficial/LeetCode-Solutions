/*
Brute Force

struct ListNode* swapPairs(struct ListNode* head) {
    int v[105], n = 0;
    for (struct ListNode* p = head; p; p = p->next) v[n++] = p->val;
    for (int i = 0; i + 1 < n; i += 2) {
        int t = v[i];
        v[i] = v[i + 1];
        v[i + 1] = t;
    }
    struct ListNode* p = head;
    for (int i = 0; i < n; i++) {
        p->val = v[i];
        p = p->next;
    }
    return head;
}
*/

/*
Better Approach

struct ListNode* swapPairs(struct ListNode* head) {
    if (!head || !head->next) return head;
    struct ListNode* second = head->next;
    head->next = swapPairs(second->next);
    second->next = head;
    return second;
}
*/

struct ListNode* swapPairs(struct ListNode* head) {
    struct ListNode dummy;
    dummy.next = head;
    struct ListNode* prev = &dummy;
    while (prev->next && prev->next->next) {
        struct ListNode* a = prev->next;
        struct ListNode* b = a->next;
        a->next = b->next;
        b->next = a;
        prev->next = b;
        prev = a;
    }
    return dummy.next;
}
