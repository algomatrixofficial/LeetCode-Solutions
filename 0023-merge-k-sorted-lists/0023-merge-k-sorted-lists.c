/*
Brute Force

int compareInts(const void* a, const void* b) {
    return *(const int*)a - *(const int*)b;
}

struct ListNode* mergeKLists(struct ListNode** lists, int listsSize) {
    int total = 0;
    for (int i = 0; i < listsSize; i++)
        for (struct ListNode* curr = lists[i]; curr != NULL; curr = curr->next) total++;
    int* values = malloc((total + 1) * sizeof(int));
    int size = 0;
    for (int i = 0; i < listsSize; i++)
        for (struct ListNode* curr = lists[i]; curr != NULL; curr = curr->next) values[size++] = curr->val;
    qsort(values, size, sizeof(int), compareInts);
    struct ListNode dummy = {0, NULL};
    struct ListNode* tail = &dummy;
    for (int i = 0; i < size; i++) {
        tail->next = malloc(sizeof(struct ListNode));
        tail = tail->next;
        tail->val = values[i];
        tail->next = NULL;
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
    while (first != NULL && second != NULL) {
        if (first->val <= second->val) {
            tail->next = first;
            first = first->next;
        } else {
            tail->next = second;
            second = second->next;
        }
        tail = tail->next;
    }
    tail->next = first != NULL ? first : second;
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
        struct ListNode* temp = heap[i];
        heap[i] = heap[(i - 1) / 2];
        heap[(i - 1) / 2] = temp;
        i = (i - 1) / 2;
    }
}

struct ListNode* heapPop(struct ListNode** heap, int* size) {
    struct ListNode* top = heap[0];
    heap[0] = heap[--(*size)];
    int i = 0;
    while (1) {
        int left = 2 * i + 1, right = left + 1, smallest = i;
        if (left < *size && heap[left]->val < heap[smallest]->val) smallest = left;
        if (right < *size && heap[right]->val < heap[smallest]->val) smallest = right;
        if (smallest == i) break;
        struct ListNode* temp = heap[i];
        heap[i] = heap[smallest];
        heap[smallest] = temp;
        i = smallest;
    }
    return top;
}

struct ListNode* mergeKLists(struct ListNode** lists, int listsSize) {
    struct ListNode** heap = malloc((listsSize + 1) * sizeof(struct ListNode*));
    int size = 0;
    for (int i = 0; i < listsSize; i++)
        if (lists[i] != NULL) heapPush(heap, &size, lists[i]);
    struct ListNode dummy = {0, NULL};
    struct ListNode* tail = &dummy;
    while (size > 0) {
        struct ListNode* smallest = heapPop(heap, &size);
        tail->next = smallest;
        tail = smallest;
        if (smallest->next != NULL) heapPush(heap, &size, smallest->next);
    }
    free(heap);
    return dummy.next;
}