/*
Brute Force

struct ListNode* sortList(struct ListNode* head) {
    struct ListNode dummy = {0, NULL};
    struct ListNode* curr = head;
    while (curr != NULL) {
        struct ListNode* next = curr->next;
        struct ListNode* prev = &dummy;
        while (prev->next != NULL && prev->next->val < curr->val) prev = prev->next;
        curr->next = prev->next;
        prev->next = curr;
        curr = next;
    }
    return dummy.next;
}
*/

/*
Better Approach

int compareInts(const void* a, const void* b) {
    int x = *(const int*)a, y = *(const int*)b;
    return (x > y) - (x < y);
}

struct ListNode* sortList(struct ListNode* head) {
    int n = 0;
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next) n++;
    int* values = malloc((n + 1) * sizeof(int));
    int i = 0;
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next) values[i++] = curr->val;
    qsort(values, n, sizeof(int), compareInts);
    i = 0;
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next) curr->val = values[i++];
    free(values);
    return head;
}
*/

struct ListNode* findMiddle(struct ListNode* head) {
    struct ListNode* slow = head;
    struct ListNode* fast = head->next;
    while (fast != NULL && fast->next != NULL) {
        slow = slow->next;
        fast = fast->next->next;
    }
    return slow;
}

struct ListNode* merge(struct ListNode* left, struct ListNode* right) {
    struct ListNode dummy = {0, NULL};
    struct ListNode* tail = &dummy;
    while (left != NULL && right != NULL) {
        if (left->val <= right->val) {
            tail->next = left;
            left = left->next;
        } else {
            tail->next = right;
            right = right->next;
        }
        tail = tail->next;
    }
    tail->next = left != NULL ? left : right;
    return dummy.next;
}

struct ListNode* sortList(struct ListNode* head) {
    if (head == NULL || head->next == NULL) return head;
    struct ListNode* middle = findMiddle(head);
    struct ListNode* right = middle->next;
    middle->next = NULL;
    struct ListNode* left = sortList(head);
    right = sortList(right);
    return merge(left, right);
}