/*
Brute Force

struct Node* newNode(int val) {
    struct Node* node = malloc(sizeof(struct Node));
    node->val = val;
    node->next = NULL;
    node->random = NULL;
    return node;
}

struct Node* copyRandomList(struct Node* head) {
    if (head == NULL) return NULL;
    struct Node* copyHead = newNode(head->val);
    struct Node* tail = copyHead;
    for (struct Node* curr = head->next; curr != NULL; curr = curr->next) {
        tail->next = newNode(curr->val);
        tail = tail->next;
    }
    struct Node* copy = copyHead;
    for (struct Node* curr = head; curr != NULL; curr = curr->next, copy = copy->next) {
        if (curr->random == NULL) continue;
        int index = 0;
        for (struct Node* walker = head; walker != curr->random; walker = walker->next) index++;
        struct Node* target = copyHead;
        for (int count = 1; count <= index; count++) target = target->next;
        copy->random = target;
    }
    return copyHead;
}
*/

/*
Better Approach

struct MapEntry {
    struct Node* key;
    struct Node* value;
    UT_hash_handle hh;
};

struct Node* lookup(struct MapEntry* map, struct Node* key) {
    if (key == NULL) return NULL;
    struct MapEntry* entry;
    HASH_FIND_PTR(map, &key, entry);
    return entry->value;
}

struct Node* copyRandomList(struct Node* head) {
    struct MapEntry* map = NULL;
    for (struct Node* curr = head; curr != NULL; curr = curr->next) {
        struct MapEntry* entry = malloc(sizeof(struct MapEntry));
        entry->key = curr;
        entry->value = malloc(sizeof(struct Node));
        entry->value->val = curr->val;
        HASH_ADD_PTR(map, key, entry);
    }
    for (struct Node* curr = head; curr != NULL; curr = curr->next) {
        struct Node* copy = lookup(map, curr);
        copy->next = lookup(map, curr->next);
        copy->random = lookup(map, curr->random);
    }
    return lookup(map, head);
}
*/

struct Node* copyRandomList(struct Node* head) {
    if (head == NULL) return NULL;
    for (struct Node* curr = head; curr != NULL; ) {
        struct Node* copy = malloc(sizeof(struct Node));
        copy->val = curr->val;
        copy->random = NULL;
        copy->next = curr->next;
        curr->next = copy;
        curr = copy->next;
    }
    for (struct Node* curr = head; curr != NULL; curr = curr->next->next)
        if (curr->random != NULL) curr->next->random = curr->random->next;
    struct Node* copyHead = head->next;
    for (struct Node* curr = head; curr != NULL; curr = curr->next) {
        struct Node* copy = curr->next;
        curr->next = copy->next;
        if (copy->next != NULL) copy->next = copy->next->next;
    }
    return copyHead;
}