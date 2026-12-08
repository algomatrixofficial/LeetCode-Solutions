/*
Brute Force

struct ListNode* oddEvenList(struct ListNode* head) {
    if (head == NULL) return head;
    int n = 0;
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next) n++;
    int* values = malloc(n * sizeof(int));
    int size = 0;
    struct ListNode* curr = head;
    while (curr != NULL && curr->next != NULL) {
        values[size++] = curr->val;
        curr = curr->next->next;
    }
    if (curr != NULL) values[size++] = curr->val;
    curr = head->next;
    while (curr != NULL && curr->next != NULL) {
        values[size++] = curr->val;
        curr = curr->next->next;
    }
    if (curr != NULL) values[size++] = curr->val;
    int i = 0;
    for (curr = head; curr != NULL; curr = curr->next) curr->val = values[i++];
    free(values);
    return head;
}
*/

/*
Better Approach

struct ListNode* oddEvenList(struct ListNode* head) {
    if (head == NULL) return head;
    int n = 0;
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next) n++;
    struct ListNode** nodes = malloc(n * sizeof(struct ListNode*));
    int total = 0, index = 1;
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next, index++)
        if (index % 2 == 1) nodes[total++] = curr;
    index = 1;
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next, index++)
        if (index % 2 == 0) nodes[total++] = curr;
    for (int i = 0; i < total - 1; i++) nodes[i]->next = nodes[i + 1];
    nodes[total - 1]->next = NULL;
    struct ListNode* result = nodes[0];
    free(nodes);
    return result;
}
*/

struct ListNode* oddEvenList(struct ListNode* head) {
    if (head == NULL || head->next == NULL) return head;
    struct ListNode* odd = head;
    struct ListNode* even = head->next;
    struct ListNode* evenHead = even;
    while (even != NULL && even->next != NULL) {
        odd->next = even->next;
        odd = odd->next;
        even->next = odd->next;
        even = even->next;
    }
    odd->next = evenHead;
    return head;
}