/*
Brute Force

struct ListNode* rotateRight(struct ListNode* head, int k) {
    if (head == NULL || head->next == NULL) return head;
    for (int move = 1; move <= k; move++) {
        struct ListNode* prev = head;
        while (prev->next->next != NULL) prev = prev->next;
        struct ListNode* last = prev->next;
        prev->next = NULL;
        last->next = head;
        head = last;
    }
    return head;
}
*/

/*
Better Approach

struct ListNode* rotateRight(struct ListNode* head, int k) {
    if (head == NULL || head->next == NULL) return head;
    int n = 0;
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next) n++;
    k = k % n;
    for (int move = 1; move <= k; move++) {
        struct ListNode* prev = head;
        while (prev->next->next != NULL) prev = prev->next;
        struct ListNode* last = prev->next;
        prev->next = NULL;
        last->next = head;
        head = last;
    }
    return head;
}
*/

struct ListNode* rotateRight(struct ListNode* head, int k) {
    if (head == NULL || head->next == NULL) return head;
    int len = 1;
    struct ListNode* tail = head;
    while (tail->next != NULL) {
        tail = tail->next;
        len++;
    }
    k = k % len;
    if (k == 0) return head;
    tail->next = head;
    struct ListNode* newTail = head;
    for (int i = 0; i < len - k - 1; i++) newTail = newTail->next;
    head = newTail->next;
    newTail->next = NULL;
    return head;
}