/*
Brute Force

class Solution {
public:
    void reorderList(ListNode* head) {
        ListNode* cur = head;
        while (cur && cur->next && cur->next->next) {
            ListNode* prev = cur;
            while (prev->next->next) prev = prev->next;
            ListNode* last = prev->next;
            prev->next = nullptr;
            last->next = cur->next;
            cur->next = last;
            cur = last->next;
        }
    }
};
*/

/*
Better Approach

class Solution {
public:
    void reorderList(ListNode* head) {
        vector<ListNode*> nodes;
        for (ListNode* p = head; p; p = p->next) nodes.push_back(p);
        int i = 0, j = nodes.size() - 1;
        while (i < j) {
            nodes[i]->next = nodes[j];
            i++;
            if (i == j) break;
            nodes[j]->next = nodes[i];
            j--;
        }
        nodes[i]->next = nullptr;
    }
};
*/

class Solution {
public:
    void reorderList(ListNode* head) {
        ListNode* slow = head;
        ListNode* fast = head;
        while (fast->next && fast->next->next) {
            slow = slow->next;
            fast = fast->next->next;
        }
        ListNode* prev = nullptr;
        ListNode* cur = slow->next;
        slow->next = nullptr;
        while (cur) {
            ListNode* nxt = cur->next;
            cur->next = prev;
            prev = cur;
            cur = nxt;
        }
        ListNode* first = head;
        ListNode* second = prev;
        while (second) {
            ListNode* a = first->next;
            ListNode* b = second->next;
            first->next = second;
            second->next = a;
            first = a;
            second = b;
        }
    }
};
