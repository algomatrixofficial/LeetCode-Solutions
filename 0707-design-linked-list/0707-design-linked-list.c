/*
Brute Force

typedef struct {
    int* arr;
    int capacity;
    int size;
} MyLinkedList;

MyLinkedList* myLinkedListCreate() {
    MyLinkedList* obj = malloc(sizeof(MyLinkedList));
    obj->capacity = 4;
    obj->arr = malloc(obj->capacity * sizeof(int));
    obj->size = 0;
    return obj;
}

int myLinkedListGet(MyLinkedList* obj, int index) {
    if (index >= obj->size) return -1;
    return obj->arr[index];
}

void myLinkedListAddAtIndex(MyLinkedList* obj, int index, int val) {
    if (index > obj->size) return;
    if (obj->size == obj->capacity) {
        obj->capacity *= 2;
        obj->arr = realloc(obj->arr, obj->capacity * sizeof(int));
    }
    for (int i = obj->size; i > index; i--) obj->arr[i] = obj->arr[i - 1];
    obj->arr[index] = val;
    obj->size++;
}

void myLinkedListAddAtHead(MyLinkedList* obj, int val) {
    myLinkedListAddAtIndex(obj, 0, val);
}

void myLinkedListAddAtTail(MyLinkedList* obj, int val) {
    myLinkedListAddAtIndex(obj, obj->size, val);
}

void myLinkedListDeleteAtIndex(MyLinkedList* obj, int index) {
    if (index >= obj->size) return;
    for (int i = index; i < obj->size - 1; i++) obj->arr[i] = obj->arr[i + 1];
    obj->size--;
}

void myLinkedListFree(MyLinkedList* obj) {
    free(obj->arr);
    free(obj);
}
*/

/*
Better Approach

typedef struct Node {
    int val;
    struct Node* next;
} Node;

typedef struct {
    Node* dummy;
    int size;
} MyLinkedList;

MyLinkedList* myLinkedListCreate() {
    MyLinkedList* obj = malloc(sizeof(MyLinkedList));
    obj->dummy = calloc(1, sizeof(Node));
    obj->size = 0;
    return obj;
}

int myLinkedListGet(MyLinkedList* obj, int index) {
    if (index >= obj->size) return -1;
    Node* curr = obj->dummy->next;
    for (int i = 0; i < index; i++) curr = curr->next;
    return curr->val;
}

void myLinkedListAddAtIndex(MyLinkedList* obj, int index, int val) {
    if (index > obj->size) return;
    Node* prev = obj->dummy;
    for (int i = 0; i < index; i++) prev = prev->next;
    Node* node = malloc(sizeof(Node));
    node->val = val;
    node->next = prev->next;
    prev->next = node;
    obj->size++;
}

void myLinkedListAddAtHead(MyLinkedList* obj, int val) {
    myLinkedListAddAtIndex(obj, 0, val);
}

void myLinkedListAddAtTail(MyLinkedList* obj, int val) {
    myLinkedListAddAtIndex(obj, obj->size, val);
}

void myLinkedListDeleteAtIndex(MyLinkedList* obj, int index) {
    if (index >= obj->size) return;
    Node* prev = obj->dummy;
    for (int i = 0; i < index; i++) prev = prev->next;
    Node* removed = prev->next;
    prev->next = removed->next;
    free(removed);
    obj->size--;
}

void myLinkedListFree(MyLinkedList* obj) {
    Node* curr = obj->dummy;
    while (curr != NULL) {
        Node* next = curr->next;
        free(curr);
        curr = next;
    }
    free(obj);
}
*/

typedef struct Node {
    int val;
    struct Node* prev;
    struct Node* next;
} Node;

typedef struct {
    Node* head;
    Node* tail;
    int size;
} MyLinkedList;

MyLinkedList* myLinkedListCreate() {
    MyLinkedList* obj = malloc(sizeof(MyLinkedList));
    obj->head = calloc(1, sizeof(Node));
    obj->tail = calloc(1, sizeof(Node));
    obj->head->next = obj->tail;
    obj->tail->prev = obj->head;
    obj->size = 0;
    return obj;
}

Node* nodeAt(MyLinkedList* obj, int index) {
    Node* curr;
    if (index < obj->size - index) {
        curr = obj->head->next;
        for (int i = 0; i < index; i++) curr = curr->next;
    } else {
        curr = obj->tail->prev;
        for (int i = 0; i < obj->size - 1 - index; i++) curr = curr->prev;
    }
    return curr;
}

int myLinkedListGet(MyLinkedList* obj, int index) {
    if (index >= obj->size) return -1;
    return nodeAt(obj, index)->val;
}

void myLinkedListAddAtIndex(MyLinkedList* obj, int index, int val) {
    if (index > obj->size) return;
    Node* after = index == obj->size ? obj->tail : nodeAt(obj, index);
    Node* before = after->prev;
    Node* node = malloc(sizeof(Node));
    node->val = val;
    node->prev = before;
    node->next = after;
    before->next = node;
    after->prev = node;
    obj->size++;
}

void myLinkedListAddAtHead(MyLinkedList* obj, int val) {
    myLinkedListAddAtIndex(obj, 0, val);
}

void myLinkedListAddAtTail(MyLinkedList* obj, int val) {
    myLinkedListAddAtIndex(obj, obj->size, val);
}

void myLinkedListDeleteAtIndex(MyLinkedList* obj, int index) {
    if (index >= obj->size) return;
    Node* node = nodeAt(obj, index);
    node->prev->next = node->next;
    node->next->prev = node->prev;
    free(node);
    obj->size--;
}

void myLinkedListFree(MyLinkedList* obj) {
    Node* curr = obj->head;
    while (curr != NULL) {
        Node* next = curr->next;
        free(curr);
        curr = next;
    }
    free(obj);
}