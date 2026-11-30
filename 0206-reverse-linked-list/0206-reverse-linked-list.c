/*
Brute Force

struct ListNode* reverseList(struct ListNode* head) {
    int v[5005], n = 0;
    for (struct ListNode* p = head; p; p = p->next) v[n++] = p->val;
    struct ListNode* p = head;
    for (int i = n - 1; i >= 0; i--) {
        p->val = v[i];
        p = p->next;
    }
    return head;
}
*/

/*
Better Approach

struct ListNode* reverseList(struct ListNode* head) {
    if (!head || !head->next) return head;
    struct ListNode* rest = reverseList(head->next);
    head->next->next = head;
    head->next = NULL;
    return rest;
}
*/

struct ListNode* reverseList(struct ListNode* head) {
    struct ListNode* prev = NULL;
    while (head) {
        struct ListNode* nxt = head->next;
        head->next = prev;
        prev = head;
        head = nxt;
    }
    return prev;
}
