/*
Brute Force

struct ListNode *detectCycle(struct ListNode *head) {
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next) {
        struct ListNode* check = head;
        while (true) {
            if (curr->next == check) return check;
            if (check == curr) break;
            check = check->next;
        }
    }
    return NULL;
}
*/

/*
Better Approach

struct SetEntry {
    struct ListNode* key;
    UT_hash_handle hh;
};

struct ListNode *detectCycle(struct ListNode *head) {
    struct SetEntry* visited = NULL;
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next) {
        struct SetEntry* entry;
        HASH_FIND_PTR(visited, &curr, entry);
        if (entry != NULL) return curr;
        entry = malloc(sizeof(struct SetEntry));
        entry->key = curr;
        HASH_ADD_PTR(visited, key, entry);
    }
    return NULL;
}
*/

struct ListNode *detectCycle(struct ListNode *head) {
    struct ListNode* slow = head;
    struct ListNode* fast = head;
    while (fast != NULL && fast->next != NULL) {
        slow = slow->next;
        fast = fast->next->next;
        if (slow == fast) {
            slow = head;
            while (slow != fast) {
                slow = slow->next;
                fast = fast->next;
            }
            return slow;
        }
    }
    return NULL;
}