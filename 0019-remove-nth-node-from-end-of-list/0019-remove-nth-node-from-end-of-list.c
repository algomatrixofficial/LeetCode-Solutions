/*
Brute Force

struct ListNode* removeNthFromEnd(struct ListNode* head, int n) {
    int count = 0;
    for (struct ListNode* curr = head; curr; curr = curr->next) count++;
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
    struct ListNode* nodes[31];
    int size = 0;
    for (struct ListNode* curr = head; curr; curr = curr->next) nodes[size++] = curr;
    int index = size - n;
    if (index == 0) return head->next;
    nodes[index - 1]->next = nodes[index]->next;
    return head;
}
*/

struct ListNode* removeNthFromEnd(struct ListNode* head, int n) {
    struct ListNode dummy = {0, head};
    struct ListNode* slow = &dummy;
    struct ListNode* fast = &dummy;
    for (int i = 0; i < n; i++) fast = fast->next;
    while (fast->next) {
        slow = slow->next;
        fast = fast->next;
    }
    slow->next = slow->next->next;
    return dummy.next;
}
