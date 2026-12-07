/*
Brute Force

int flipState(int s, int p) {
    int low = s & ((1 << (3 * p)) - 1), res = s ^ low;
    for (int i = 0; i < p; i++) res |= ((low >> (3 * i)) & 7) << (3 * (p - 1 - i));
    return res;
}

#define CAP 262144
int keys[CAP];
long long vals[CAP];
bool used[CAP];
int order[CAP];

int slotOf(int key) {
    unsigned h = (unsigned)key * 2654435761u % CAP;
    while (used[h] && keys[h] != key) h = (h + 1) % CAP;
    return h;
}

int sortArray(int* nums, int numsSize, int* pre, int preSize, int* cost, int costSize) {
    int n = numsSize, start = 0, goal = 0, count = 0;
    for (int i = 0; i < n; i++) {
        start |= nums[i] << (3 * i);
        goal |= i << (3 * i);
    }
    memset(used, 0, sizeof(used));
    int h = slotOf(start);
    used[h] = true; keys[h] = start; vals[h] = LLONG_MAX;
    order[count++] = start;
    for (int idx = 0; idx < count; idx++)
        for (int k = 0; k < preSize; k++) {
            int t = flipState(order[idx], pre[k]), slot = slotOf(t);
            if (!used[slot]) {
                used[slot] = true; keys[slot] = t; vals[slot] = LLONG_MAX;
                order[count++] = t;
            }
        }
    if (!used[slotOf(goal)]) return -1;
    vals[slotOf(start)] = 0;
    bool changed = true;
    while (changed) {
        changed = false;
        for (int idx = 0; idx < count; idx++) {
            long long d = vals[slotOf(order[idx])];
            if (d == LLONG_MAX) continue;
            for (int k = 0; k < preSize; k++) {
                int slot = slotOf(flipState(order[idx], pre[k]));
                if (d + cost[k] < vals[slot]) {
                    vals[slot] = d + cost[k];
                    changed = true;
                }
            }
        }
    }
    return (int)vals[slotOf(goal)];
}
*/

/*
Better Approach

#define CAP 262144
int keys[CAP];
long long vals[CAP];
bool used[CAP];
unsigned long long heap[400000];
int heapSize;

int slotOf(int key) {
    unsigned h = (unsigned)key * 2654435761u % CAP;
    while (used[h] && keys[h] != key) h = (h + 1) % CAP;
    return h;
}

void heapPush(unsigned long long x) {
    int i = heapSize++;
    heap[i] = x;
    while (i > 0 && heap[(i - 1) / 2] > heap[i]) {
        unsigned long long t = heap[i]; heap[i] = heap[(i - 1) / 2]; heap[(i - 1) / 2] = t;
        i = (i - 1) / 2;
    }
}

unsigned long long heapPop() {
    unsigned long long top = heap[0];
    heap[0] = heap[--heapSize];
    int i = 0;
    while (1) {
        int l = 2 * i + 1, r = l + 1, m = i;
        if (l < heapSize && heap[l] < heap[m]) m = l;
        if (r < heapSize && heap[r] < heap[m]) m = r;
        if (m == i) break;
        unsigned long long t = heap[i]; heap[i] = heap[m]; heap[m] = t;
        i = m;
    }
    return top;
}

int sortArray(int* nums, int numsSize, int* pre, int preSize, int* cost, int costSize) {
    int n = numsSize, start = 0, goal = 0;
    for (int i = 0; i < n; i++) {
        start |= nums[i] << (3 * i);
        goal |= i << (3 * i);
    }
    memset(used, 0, sizeof(used));
    heapSize = 0;
    int h = slotOf(start);
    used[h] = true; keys[h] = start; vals[h] = 0;
    heapPush((unsigned long long)start);
    while (heapSize) {
        unsigned long long top = heapPop();
        long long d = (long long)(top >> 24);
        int s = (int)(top & 0xFFFFFF);
        if (s == goal) return (int)d;
        if (d > vals[slotOf(s)]) continue;
        int arr[8];
        for (int i = 0; i < n; i++) arr[i] = (s >> (3 * i)) & 7;
        for (int k = 0; k < preSize; k++) {
            int tmp[8];
            memcpy(tmp, arr, sizeof(arr));
            for (int i = 0, j = pre[k] - 1; i < j; i++, j--) { int x = tmp[i]; tmp[i] = tmp[j]; tmp[j] = x; }
            int t = 0;
            for (int i = 0; i < n; i++) t |= tmp[i] << (3 * i);
            int slot = slotOf(t);
            long long nd = d + cost[k];
            if (!used[slot] || nd < vals[slot]) {
                used[slot] = true; keys[slot] = t; vals[slot] = nd;
                heapPush(((unsigned long long)nd << 24) | (unsigned)t);
            }
        }
    }
    return -1;
}
*/

int flipState(int s, int p) {
    int low = s & ((1 << (3 * p)) - 1), res = s ^ low;
    for (int i = 0; i < p; i++) res |= ((low >> (3 * i)) & 7) << (3 * (p - 1 - i));
    return res;
}

#define CAP 262144
int keys[CAP];
long long vals[CAP];
bool used[CAP];
unsigned long long heap[400000];
int heapSize;

int slotOf(int key) {
    unsigned h = (unsigned)key * 2654435761u % CAP;
    while (used[h] && keys[h] != key) h = (h + 1) % CAP;
    return h;
}

void heapPush(unsigned long long x) {
    int i = heapSize++;
    heap[i] = x;
    while (i > 0 && heap[(i - 1) / 2] > heap[i]) {
        unsigned long long t = heap[i]; heap[i] = heap[(i - 1) / 2]; heap[(i - 1) / 2] = t;
        i = (i - 1) / 2;
    }
}

unsigned long long heapPop() {
    unsigned long long top = heap[0];
    heap[0] = heap[--heapSize];
    int i = 0;
    while (1) {
        int l = 2 * i + 1, r = l + 1, m = i;
        if (l < heapSize && heap[l] < heap[m]) m = l;
        if (r < heapSize && heap[r] < heap[m]) m = r;
        if (m == i) break;
        unsigned long long t = heap[i]; heap[i] = heap[m]; heap[m] = t;
        i = m;
    }
    return top;
}

int sortArray(int* nums, int numsSize, int* pre, int preSize, int* cost, int costSize) {
    int n = numsSize, start = 0, goal = 0;
    for (int i = 0; i < n; i++) {
        start |= nums[i] << (3 * i);
        goal |= i << (3 * i);
    }
    memset(used, 0, sizeof(used));
    heapSize = 0;
    int h = slotOf(start);
    used[h] = true; keys[h] = start; vals[h] = 0;
    heapPush((unsigned long long)start);
    while (heapSize) {
        unsigned long long top = heapPop();
        long long d = (long long)(top >> 24);
        int s = (int)(top & 0xFFFFFF);
        if (s == goal) return (int)d;
        if (d > vals[slotOf(s)]) continue;
        for (int k = 0; k < preSize; k++) {
            int t = flipState(s, pre[k]);
            int slot = slotOf(t);
            long long nd = d + cost[k];
            if (!used[slot] || nd < vals[slot]) {
                used[slot] = true; keys[slot] = t; vals[slot] = nd;
                heapPush(((unsigned long long)nd << 24) | (unsigned)t);
            }
        }
    }
    return -1;
}
