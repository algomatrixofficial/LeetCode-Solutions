/*
Brute Force

bool hasCycle(struct ListNode *head) {
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next) {
        struct ListNode* check = head;
        while (true) {
            if (curr->next == check) return true;
            if (check == curr) break;
            check = check->next;
        }
    }
    return false;
}
*/

/*
Better Approach

struct SetEntry {
    struct ListNode* key;
    UT_hash_handle hh;
};

bool hasCycle(struct ListNode *head) {
    struct SetEntry* visited = NULL;
    for (struct ListNode* curr = head; curr != NULL; curr = curr->next) {
        struct SetEntry* entry;
        HASH_FIND_PTR(visited, &curr, entry);
        if (entry != NULL) return true;
        entry = malloc(sizeof(struct SetEntry));
        entry->key = curr;
        HASH_ADD_PTR(visited, key, entry);
    }
    return false;
}
*/

bool hasCycle(struct ListNode *head) {
    struct ListNode* slow = head;
    struct ListNode* fast = head;
    while (fast != NULL && fast->next != NULL) {
        slow = slow->next;
        fast = fast->next->next;
        if (slow == fast) return true;
    }
    return false;
}