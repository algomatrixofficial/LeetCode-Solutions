/*
Brute Force

class MyLinkedList {
    vector<int> arr;
    int size;

public:
    MyLinkedList() : arr(4), size(0) {}

    int get(int index) {
        if (index >= size) return -1;
        return arr[index];
    }

    void addAtHead(int val) { addAtIndex(0, val); }

    void addAtTail(int val) { addAtIndex(size, val); }

    void addAtIndex(int index, int val) {
        if (index > size) return;
        if (size == (int)arr.size()) arr.resize(arr.size() * 2);
        for (int i = size; i > index; i--) arr[i] = arr[i - 1];
        arr[index] = val;
        size++;
    }

    void deleteAtIndex(int index) {
        if (index >= size) return;
        for (int i = index; i < size - 1; i++) arr[i] = arr[i + 1];
        size--;
    }
};
*/

/*
Better Approach

class MyLinkedList {
    struct Node {
        int val;
        Node* next;
        Node(int v) : val(v), next(nullptr) {}
    };
    Node* dummy;
    int size;

public:
    MyLinkedList() : dummy(new Node(0)), size(0) {}

    int get(int index) {
        if (index >= size) return -1;
        Node* curr = dummy->next;
        for (int i = 0; i < index; i++) curr = curr->next;
        return curr->val;
    }

    void addAtHead(int val) { addAtIndex(0, val); }

    void addAtTail(int val) { addAtIndex(size, val); }

    void addAtIndex(int index, int val) {
        if (index > size) return;
        Node* prev = dummy;
        for (int i = 0; i < index; i++) prev = prev->next;
        Node* node = new Node(val);
        node->next = prev->next;
        prev->next = node;
        size++;
    }

    void deleteAtIndex(int index) {
        if (index >= size) return;
        Node* prev = dummy;
        for (int i = 0; i < index; i++) prev = prev->next;
        prev->next = prev->next->next;
        size--;
    }
};
*/

class MyLinkedList {
    struct Node {
        int val;
        Node* prev;
        Node* next;
        Node(int v) : val(v), prev(nullptr), next(nullptr) {}
    };
    Node* head;
    Node* tail;
    int size;

    Node* nodeAt(int index) {
        Node* curr;
        if (index < size - index) {
            curr = head->next;
            for (int i = 0; i < index; i++) curr = curr->next;
        } else {
            curr = tail->prev;
            for (int i = 0; i < size - 1 - index; i++) curr = curr->prev;
        }
        return curr;
    }

public:
    MyLinkedList() {
        head = new Node(0);
        tail = new Node(0);
        head->next = tail;
        tail->prev = head;
        size = 0;
    }

    int get(int index) {
        if (index >= size) return -1;
        return nodeAt(index)->val;
    }

    void addAtHead(int val) { addAtIndex(0, val); }

    void addAtTail(int val) { addAtIndex(size, val); }

    void addAtIndex(int index, int val) {
        if (index > size) return;
        Node* after = index == size ? tail : nodeAt(index);
        Node* before = after->prev;
        Node* node = new Node(val);
        node->prev = before;
        node->next = after;
        before->next = node;
        after->prev = node;
        size++;
    }

    void deleteAtIndex(int index) {
        if (index >= size) return;
        Node* node = nodeAt(index);
        node->prev->next = node->next;
        node->next->prev = node->prev;
        size--;
    }
};