/*
Brute Force

void reorderList(struct ListNode* head) {
    struct ListNode* cur = head;
    while (cur && cur->next && cur->next->next) {
        struct ListNode* prev = cur;
        while (prev->next->next) prev = prev->next;
        struct ListNode* last = prev->next;
        prev->next = NULL;
        last->next = cur->next;
        cur->next = last;
        cur = last->next;
    }
}
*/

/*
Better Approach

void reorderList(struct ListNode* head) {
    struct ListNode* nodes[50005];
    int n = 0;
    for (struct ListNode* p = head; p; p = p->next) nodes[n++] = p;
    int i = 0, j = n - 1;
    while (i < j) {
        nodes[i]->next = nodes[j];
        i++;
        if (i == j) break;
        nodes[j]->next = nodes[i];
        j--;
    }
    nodes[i]->next = NULL;
}
*/

void reorderList(struct ListNode* head) {
    struct ListNode* slow = head;
    struct ListNode* fast = head;
    while (fast->next && fast->next->next) {
        slow = slow->next;
        fast = fast->next->next;
    }
    struct ListNode* prev = NULL;
    struct ListNode* cur = slow->next;
    slow->next = NULL;
    while (cur) {
        struct ListNode* nxt = cur->next;
        cur->next = prev;
        prev = cur;
        cur = nxt;
    }
    struct ListNode* first = head;
    struct ListNode* second = prev;
    while (second) {
        struct ListNode* a = first->next;
        struct ListNode* b = second->next;
        first->next = second;
        second->next = a;
        first = a;
        second = b;
    }
}
