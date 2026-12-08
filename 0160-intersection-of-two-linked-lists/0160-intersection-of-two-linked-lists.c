/*
Brute Force

struct SetEntry {
    struct ListNode* key;
    UT_hash_handle hh;
};

struct ListNode *getIntersectionNode(struct ListNode *headA, struct ListNode *headB) {
    struct SetEntry* seen = NULL;
    for (struct ListNode* a = headA; a != NULL; a = a->next) {
        struct SetEntry* entry = malloc(sizeof(struct SetEntry));
        entry->key = a;
        HASH_ADD_PTR(seen, key, entry);
    }
    for (struct ListNode* b = headB; b != NULL; b = b->next) {
        struct SetEntry* entry;
        HASH_FIND_PTR(seen, &b, entry);
        if (entry != NULL) return b;
    }
    return NULL;
}
*/

/*
Better Approach

int length(struct ListNode* node) {
    int count = 0;
    for (; node != NULL; node = node->next) count++;
    return count;
}

struct ListNode *getIntersectionNode(struct ListNode *headA, struct ListNode *headB) {
    int lenA = length(headA), lenB = length(headB);
    struct ListNode* a = headA;
    struct ListNode* b = headB;
    while (lenA > lenB) { a = a->next; lenA--; }
    while (lenB > lenA) { b = b->next; lenB--; }
    while (a != b) {
        a = a->next;
        b = b->next;
    }
    return a;
}
*/

struct ListNode *getIntersectionNode(struct ListNode *headA, struct ListNode *headB) {
    struct ListNode* a = headA;
    struct ListNode* b = headB;
    while (a != b) {
        a = a == NULL ? headB : a->next;
        b = b == NULL ? headA : b->next;
    }
    return a;
}