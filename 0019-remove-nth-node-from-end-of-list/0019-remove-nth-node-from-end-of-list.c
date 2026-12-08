/*
Brute Force

struct ListNode* removeNthFromEnd(struct ListNode* head, int n) {
    int count = 0;
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next) count++;
    if (count == n) return head->next;
    struct ListNode* curr = head;
    for (int i = 0; i < count - n - 1; i++) curr = curr->next;
    curr->next = curr->next->next;
    return head;
}
*/

/*
Better Approach

struct ListNode* removeNthFromEnd(struct ListNode* head, int n) {
    int size = 0, capacity = 8;
    struct ListNode** nodes = malloc(capacity * sizeof(struct ListNode*));
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next) {
        if (size == capacity) {
            capacity *= 2;
            nodes = realloc(nodes, capacity * sizeof(struct ListNode*));
        }
        nodes[size++] = curr;
    }
    int index = size - n;
    struct ListNode* result = head;
    if (index == 0) result = head->next;
    else nodes[index - 1]->next = nodes[index]->next;
    free(nodes);
    return result;
}
*/

struct ListNode* removeNthFromEnd(struct ListNode* head, int n) {
    struct ListNode dummy = {0, head};
    struct ListNode* slow = &dummy;
    struct ListNode* fast = &dummy;
    for (int i = 0; i < n; i++) fast = fast->next;
    while (fast->next != NULL) {
        slow = slow->next;
        fast = fast->next;
    }
    slow->next = slow->next->next;
    return dummy.next;
}