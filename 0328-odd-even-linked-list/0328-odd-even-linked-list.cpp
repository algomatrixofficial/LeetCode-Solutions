/*
Brute Force

class Solution {
public:
    ListNode* oddEvenList(ListNode* head) {
        if (head == nullptr) return head;
        vector<int> values;
        ListNode* curr = head;
        while (curr != nullptr && curr->next != nullptr) {
            values.push_back(curr->val);
            curr = curr->next->next;
        }
        if (curr != nullptr) values.push_back(curr->val);
        curr = head->next;
        while (curr != nullptr && curr->next != nullptr) {
            values.push_back(curr->val);
            curr = curr->next->next;
        }
        if (curr != nullptr) values.push_back(curr->val);
        int i = 0;
        for (curr = head; curr != nullptr; curr = curr->next) curr->val = values[i++];
        return head;
    }
};
*/

/*
Better Approach

class Solution {
public:
    ListNode* oddEvenList(ListNode* head) {
        if (head == nullptr) return head;
        vector<ListNode*> odds, evens;
        int index = 1;
        for (ListNode* curr = head; curr != nullptr; curr = curr->next, index++) {
            if (index % 2 == 1) odds.push_back(curr);
            else evens.push_back(curr);
        }
        vector<ListNode*> nodes(odds);
        nodes.insert(nodes.end(), evens.begin(), evens.end());
        int total = nodes.size();
        for (int i = 0; i < total - 1; i++) nodes[i]->next = nodes[i + 1];
        nodes[total - 1]->next = nullptr;
        return nodes[0];
    }
};
*/

class Solution {
public:
    ListNode* oddEvenList(ListNode* head) {
        if (head == nullptr || head->next == nullptr) return head;
        ListNode* odd = head;
        ListNode* even = head->next;
        ListNode* evenHead = even;
        while (even != nullptr && even->next != nullptr) {
            odd->next = even->next;
            odd = odd->next;
            even->next = odd->next;
            even = even->next;
        }
        odd->next = evenHead;
        return head;
    }
};