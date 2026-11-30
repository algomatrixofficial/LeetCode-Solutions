/*
Brute Force

struct ListNode* removeElements(struct ListNode* head, int val) {
    int v[10005], n = 0;
    for (struct ListNode* p = head; p; p = p->next)
        if (p->val != val) v[n++] = p->val;
    struct ListNode dummy;
    dummy.next = NULL;
    struct ListNode* cur = &dummy;
    for (int i = 0; i < n; i++) {
        struct ListNode* node = malloc(sizeof(struct ListNode));
        node->val = v[i];
        node->next = NULL;
        cur->next = node;
        cur = node;
    }
    return dummy.next;
}
*/

/*
Better Approach

struct ListNode* removeElements(struct ListNode* head, int val) {
    if (!head) return NULL;
    head->next = removeElements(head->next, val);
    return head->val == val ? head->next : head;
}
*/

struct ListNode* removeElements(struct ListNode* head, int val) {
    struct ListNode dummy;
    dummy.next = head;
    struct ListNode* cur = &dummy;
    while (cur->next) {
        if (cur->next->val == val) cur->next = cur->next->next;
        else cur = cur->next;
    }
    return dummy.next;
}
