/*
Brute Force

#define CAP 128

typedef struct {
    int data[CAP];
    int head;
    int size;
} IntQueue;

void enqueue(IntQueue* q, int x) {
    q->data[(q->head + q->size) % CAP] = x;
    q->size++;
}

int dequeue(IntQueue* q) {
    int x = q->data[q->head];
    q->head = (q->head + 1) % CAP;
    q->size--;
    return x;
}

typedef struct {
    IntQueue* q1;
    IntQueue* q2;
} MyStack;

MyStack* myStackCreate() {
    MyStack* obj = malloc(sizeof(MyStack));
    obj->q1 = calloc(1, sizeof(IntQueue));
    obj->q2 = calloc(1, sizeof(IntQueue));
    return obj;
}

void myStackPush(MyStack* obj, int x) {
    enqueue(obj->q1, x);
}

int myStackPop(MyStack* obj) {
    while (obj->q1->size > 1) {
        enqueue(obj->q2, dequeue(obj->q1));
    }
    int last = dequeue(obj->q1);
    IntQueue* temp = obj->q1;
    obj->q1 = obj->q2;
    obj->q2 = temp;
    return last;
}

int myStackTop(MyStack* obj) {
    while (obj->q1->size > 1) {
        enqueue(obj->q2, dequeue(obj->q1));
    }
    int last = dequeue(obj->q1);
    enqueue(obj->q2, last);
    IntQueue* temp = obj->q1;
    obj->q1 = obj->q2;
    obj->q2 = temp;
    return last;
}

bool myStackEmpty(MyStack* obj) {
    return obj->q1->size == 0;
}

void myStackFree(MyStack* obj) {
    free(obj->q1);
    free(obj->q2);
    free(obj);
}
*/

/*
Better Approach

#define CAP 128

typedef struct {
    int data[CAP];
    int head;
    int size;
} IntQueue;

void enqueue(IntQueue* q, int x) {
    q->data[(q->head + q->size) % CAP] = x;
    q->size++;
}

int dequeue(IntQueue* q) {
    int x = q->data[q->head];
    q->head = (q->head + 1) % CAP;
    q->size--;
    return x;
}

typedef struct {
    IntQueue* q1;
    IntQueue* q2;
} MyStack;

MyStack* myStackCreate() {
    MyStack* obj = malloc(sizeof(MyStack));
    obj->q1 = calloc(1, sizeof(IntQueue));
    obj->q2 = calloc(1, sizeof(IntQueue));
    return obj;
}

void myStackPush(MyStack* obj, int x) {
    enqueue(obj->q2, x);
    while (obj->q1->size > 0) {
        enqueue(obj->q2, dequeue(obj->q1));
    }
    IntQueue* temp = obj->q1;
    obj->q1 = obj->q2;
    obj->q2 = temp;
}

int myStackPop(MyStack* obj) {
    return dequeue(obj->q1);
}

int myStackTop(MyStack* obj) {
    return obj->q1->data[obj->q1->head];
}

bool myStackEmpty(MyStack* obj) {
    return obj->q1->size == 0;
}

void myStackFree(MyStack* obj) {
    free(obj->q1);
    free(obj->q2);
    free(obj);
}
*/

#define CAP 128

typedef struct {
    int data[CAP];
    int head;
    int size;
} IntQueue;

void enqueue(IntQueue* q, int x) {
    q->data[(q->head + q->size) % CAP] = x;
    q->size++;
}

int dequeue(IntQueue* q) {
    int x = q->data[q->head];
    q->head = (q->head + 1) % CAP;
    q->size--;
    return x;
}

typedef struct {
    IntQueue q;
} MyStack;

MyStack* myStackCreate() {
    MyStack* obj = calloc(1, sizeof(MyStack));
    return obj;
}

void myStackPush(MyStack* obj, int x) {
    enqueue(&obj->q, x);
    int n = obj->q.size;
    for (int i = 0; i < n - 1; i++) {
        enqueue(&obj->q, dequeue(&obj->q));
    }
}

int myStackPop(MyStack* obj) {
    return dequeue(&obj->q);
}

int myStackTop(MyStack* obj) {
    return obj->q.data[obj->q.head];
}

bool myStackEmpty(MyStack* obj) {
    return obj->q.size == 0;
}

void myStackFree(MyStack* obj) {
    free(obj);
}
