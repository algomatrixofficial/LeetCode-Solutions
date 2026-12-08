/*
Brute Force

class Solution {
public:
    Node* copyRandomList(Node* head) {
        if (head == nullptr) return nullptr;
        Node* copyHead = new Node(head->val);
        Node* tail = copyHead;
        for (Node* curr = head->next; curr != nullptr; curr = curr->next) {
            tail->next = new Node(curr->val);
            tail = tail->next;
        }
        Node* copy = copyHead;
        for (Node* curr = head; curr != nullptr; curr = curr->next, copy = copy->next) {
            if (curr->random == nullptr) continue;
            int index = 0;
            for (Node* walker = head; walker != curr->random; walker = walker->next) index++;
            Node* target = copyHead;
            for (int count = 1; count <= index; count++) target = target->next;
            copy->random = target;
        }
        return copyHead;
    }
};
*/

/*
Better Approach

class Solution {
public:
    Node* copyRandomList(Node* head) {
        unordered_map<Node*, Node*> map;
        map[nullptr] = nullptr;
        for (Node* curr = head; curr != nullptr; curr = curr->next) map[curr] = new Node(curr->val);
        for (Node* curr = head; curr != nullptr; curr = curr->next) {
            map[curr]->next = map[curr->next];
            map[curr]->random = map[curr->random];
        }
        return map[head];
    }
};
*/

class Solution {
public:
    Node* copyRandomList(Node* head) {
        if (head == nullptr) return nullptr;
        for (Node* curr = head; curr != nullptr; ) {
            Node* copy = new Node(curr->val);
            copy->next = curr->next;
            curr->next = copy;
            curr = copy->next;
        }
        for (Node* curr = head; curr != nullptr; curr = curr->next->next)
            if (curr->random != nullptr) curr->next->random = curr->random->next;
        Node* copyHead = head->next;
        for (Node* curr = head; curr != nullptr; curr = curr->next) {
            Node* copy = curr->next;
            curr->next = copy->next;
            if (copy->next != nullptr) copy->next = copy->next->next;
        }
        return copyHead;
    }
};