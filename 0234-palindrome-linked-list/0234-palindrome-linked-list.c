/*
Brute Force

bool isPalindrome(struct ListNode* head) {
    int* v = malloc(sizeof(int) * 100005);
    int n = 0;
    for (struct ListNode* p = head; p; p = p->next) v[n++] = p->val;
    bool ok = true;
    for (int i = 0, j = n - 1; i < j; i++, j--) if (v[i] != v[j]) ok = false;
    free(v);
    return ok;
}
*/

/*
Better Approach

struct ListNode* front;

bool check(struct ListNode* node) {
    if (!node) return true;
    if (!check(node->next)) return false;
    if (node->val != front->val) return false;
    front = front->next;
    return true;
}

bool isPalindrome(struct ListNode* head) {
    front = head;
    return check(head);
}
*/

bool isPalindrome(struct ListNode* head) {
    struct ListNode* slow = head;
    struct ListNode* fast = head;
    while (fast && fast->next) {
        slow = slow->next;
        fast = fast->next->next;
    }
    struct ListNode* prev = NULL;
    while (slow) {
        struct ListNode* nxt = slow->next;
        slow->next = prev;
        prev = slow;
        slow = nxt;
    }
    for (struct ListNode *a = head, *b = prev; b; a = a->next, b = b->next) if (a->val != b->val) return false;
    return true;
}
