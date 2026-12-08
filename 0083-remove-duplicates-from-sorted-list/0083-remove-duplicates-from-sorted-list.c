/*
Brute Force

struct ListNode* deleteDuplicates(struct ListNode* head) {
    if (head == NULL) return NULL;
    int vals[305], size = 0;
    vals[size++] = head->val;
    for (struct ListNode* curr = head->next; curr != NULL; curr = curr->next)
        if (curr->val != vals[size - 1]) vals[size++] = curr->val;
    struct ListNode dummy = {0, NULL};
    struct ListNode* tail = &dummy;
    for (int i = 0; i < size; i++) {
        tail->next = malloc(sizeof(struct ListNode));
        tail = tail->next;
        tail->val = vals[i];
        tail->next = NULL;
    }
    return dummy.next;
}
*/

/*
Better Approach

struct ListNode* deleteDuplicates(struct ListNode* head) {
    if (head == NULL || head->next == NULL) return head;
    head->next = deleteDuplicates(head->next);
    if (head->val == head->next->val) head->next = head->next->next;
    return head;
}
*/

struct ListNode* deleteDuplicates(struct ListNode* head) {
    struct ListNode* curr = head;
    while (curr != NULL && curr->next != NULL) {
        if (curr->val == curr->next->val) curr->next = curr->next->next;
        else curr = curr->next;
    }
    return head;
}