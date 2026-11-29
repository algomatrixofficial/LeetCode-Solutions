/*
Brute Force

int cmp(const void* a, const void* b) {
    return *(int*)a - *(int*)b;
}

struct ListNode* mergeTwoLists(struct ListNode* list1, struct ListNode* list2) {
    int v[105], n = 0;
    for (struct ListNode* p = list1; p; p = p->next) v[n++] = p->val;
    for (struct ListNode* p = list2; p; p = p->next) v[n++] = p->val;
    qsort(v, n, sizeof(int), cmp);
    struct ListNode dummy;
    dummy.next = NULL;
    struct ListNode* cur = &dummy;
    for (int i = 0; i < n; i++) {
        struct ListNode* node = malloc(sizeof(struct ListNode));
        node->val = v[i];
        node->next = NULL;
        cur->next = node;
        cur = node;
    }
    return dummy.next;
}
*/

/*
Better Approach

struct ListNode* mergeTwoLists(struct ListNode* list1, struct ListNode* list2) {
    if (!list1) return list2;
    if (!list2) return list1;
    if (list1->val <= list2->val) {
        list1->next = mergeTwoLists(list1->next, list2);
        return list1;
    }
    list2->next = mergeTwoLists(list1, list2->next);
    return list2;
}
*/

struct ListNode* mergeTwoLists(struct ListNode* list1, struct ListNode* list2) {
    struct ListNode dummy;
    dummy.next = NULL;
    struct ListNode* cur = &dummy;
    while (list1 && list2) {
        if (list1->val <= list2->val) {
            cur->next = list1;
            list1 = list1->next;
        } else {
            cur->next = list2;
            list2 = list2->next;
        }
        cur = cur->next;
    }
    cur->next = list1 ? list1 : list2;
    return dummy.next;
}
