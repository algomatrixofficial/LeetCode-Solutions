/*
Brute Force

struct ListNode* deleteMiddle(struct ListNode* head) {
    if (head->next == NULL) return NULL;
    int n = 0;
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next) n++;
    struct ListNode** nodes = malloc(n * sizeof(struct ListNode*));
    int i = 0;
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next) nodes[i++] = curr;
    int mid = n / 2;
    nodes[mid - 1]->next = nodes[mid]->next;
    free(nodes);
    return head;
}
*/

/*
Better Approach

struct ListNode* deleteMiddle(struct ListNode* head) {
    if (head->next == NULL) return NULL;
    int n = 0;
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next) n++;
    struct ListNode* curr = head;
    for (int i = 0; i < n / 2 - 1; i++) curr = curr->next;
    curr->next = curr->next->next;
    return head;
}
*/

struct ListNode* deleteMiddle(struct ListNode* head) {
    if (head->next == NULL) return NULL;
    struct ListNode* slow = head;
    struct ListNode* fast = head->next->next;
    while (fast != NULL && fast->next != NULL) {
        slow = slow->next;
        fast = fast->next->next;
    }
    slow->next = slow->next->next;
    return head;
}