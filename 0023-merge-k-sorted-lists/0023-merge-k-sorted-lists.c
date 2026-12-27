/*
Brute Force

int cmpInt(const void* a, const void* b) {
    int x = *(const int*)a, y = *(const int*)b;
    return (x > y) - (x < y);
}

struct ListNode* mergeKLists(struct ListNode** lists, int listsSize) {
    int count = 0;
    for (int i = 0; i < listsSize; i++)
        for (struct ListNode* curr = lists[i]; curr; curr = curr->next) count++;
    int* values = malloc((count + 1) * sizeof(int));
    int k = 0;
    for (int i = 0; i < listsSize; i++)
        for (struct ListNode* curr = lists[i]; curr; curr = curr->next) values[k++] = curr->val;
    qsort(values, count, sizeof(int), cmpInt);
    struct ListNode dummy = {0, NULL};
    struct ListNode* tail = &dummy;
    for (int i = 0; i < count; i++) {
        struct ListNode* node = malloc(sizeof(struct ListNode));
        node->val = values[i];
        node->next = NULL;
        tail->next = node;
        tail = node;
    }
    free(values);
    return dummy.next;
}
*/

/*
Better Approach

struct ListNode* mergeTwo(struct ListNode* first, struct ListNode* second) {
    struct ListNode dummy = {0, NULL};
    struct ListNode* tail = &dummy;
    while (first && second) {
        if (first->val <= second->val) {
            tail->next = first;
            first = first->next;
        } else {
            tail->next = second;
            second = second->next;
        }
        tail = tail->next;
    }
    tail->next = first ? first : second;
    return dummy.next;
}

struct ListNode* mergeKLists(struct ListNode** lists, int listsSize) {
    struct ListNode* result = NULL;
    for (int i = 0; i < listsSize; i++) result = mergeTwo(result, lists[i]);
    return result;
}
*/

void heapPush(struct ListNode** heap, int* size, struct ListNode* node) {
    int i = (*size)++;
    heap[i] = node;
    while (i > 0 && heap[(i - 1) / 2]->val > heap[i]->val) {
        struct ListNode* t = heap[i];
        heap[i] = heap[(i - 1) / 2];
        heap[(i - 1) / 2] = t;
        i = (i - 1) / 2;
    }
}

struct ListNode* heapPop(struct ListNode** heap, int* size) {
    struct ListNode* top = heap[0];
    heap[0] = heap[--(*size)];
    int i = 0;
    while (1) {
        int l = 2 * i + 1, r = l + 1, m = i;
        if (l < *size && heap[l]->val < heap[m]->val) m = l;
        if (r < *size && heap[r]->val < heap[m]->val) m = r;
        if (m == i) break;
        struct ListNode* t = heap[i];
        heap[i] = heap[m];
        heap[m] = t;
        i = m;
    }
    return top;
}

struct ListNode* mergeKLists(struct ListNode** lists, int listsSize) {
    struct ListNode** heap = malloc((listsSize + 1) * sizeof(struct ListNode*));
    int size = 0;
    for (int i = 0; i < listsSize; i++)
        if (lists[i]) heapPush(heap, &size, lists[i]);
    struct ListNode dummy = {0, NULL};
    struct ListNode* tail = &dummy;
    while (size > 0) {
        struct ListNode* smallest = heapPop(heap, &size);
        tail->next = smallest;
        tail = tail->next;
        if (smallest->next) heapPush(heap, &size, smallest->next);
    }
    free(heap);
    return dummy.next;
}
