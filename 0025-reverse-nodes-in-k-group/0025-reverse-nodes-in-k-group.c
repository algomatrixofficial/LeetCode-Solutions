/*
Brute Force

struct ListNode* reverseKGroup(struct ListNode* head, int k) {
    int v[5005], n = 0;
    for (struct ListNode* p = head; p; p = p->next) v[n++] = p->val;
    for (int i = 0; i + k <= n; i += k) {
        for (int l = i, r = i + k - 1; l < r; l++, r--) {
            int t = v[l];
            v[l] = v[r];
            v[r] = t;
        }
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

struct ListNode* reverseKGroup(struct ListNode* head, int k) {
    struct ListNode* p = head;
    for (int i = 0; i < k; i++) {
        if (!p) return head;
        p = p->next;
    }
    struct ListNode* prev = reverseKGroup(p, k);
    struct ListNode* cur = head;
    for (int i = 0; i < k; i++) {
        struct ListNode* nxt = cur->next;
        cur->next = prev;
        prev = cur;
        cur = nxt;
    }
    return prev;
}
*/

struct ListNode* reverseKGroup(struct ListNode* head, int k) {
    struct ListNode dummy;
    dummy.next = head;
    struct ListNode* groupPrev = &dummy;
    while (1) {
        struct ListNode* kth = groupPrev;
        for (int i = 0; i < k && kth; i++) kth = kth->next;
        if (!kth) break;
        struct ListNode* groupNext = kth->next;
        struct ListNode* prev = groupNext;
        struct ListNode* cur = groupPrev->next;
        while (cur != groupNext) {
            struct ListNode* nxt = cur->next;
            cur->next = prev;
            prev = cur;
            cur = nxt;
        }
        struct ListNode* first = groupPrev->next;
        groupPrev->next = kth;
        groupPrev = first;
    }
    return dummy.next;
}
