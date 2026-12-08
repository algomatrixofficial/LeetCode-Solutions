/*
Brute Force

struct ListNode* middleNode(struct ListNode* head) {
    struct ListNode* nodes[101];
    int n = 0;
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next) nodes[n++] = curr;
    return nodes[n / 2];
}
*/

/*
Better Approach

struct ListNode* middleNode(struct ListNode* head) {
    int n = 0;
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next) n++;
    struct ListNode* curr = head;
    for (int i = 0; i < n / 2; i++) curr = curr->next;
    return curr;
}
*/

struct ListNode* middleNode(struct ListNode* head) {
    struct ListNode* slow = head;
    struct ListNode* fast = head;
    while (fast != NULL && fast->next != NULL) {
        slow = slow->next;
        fast = fast->next->next;
    }
    return slow;
}