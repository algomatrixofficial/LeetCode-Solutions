/*
Brute Force

class Solution {
public:
    ListNode* sortList(ListNode* head) {
        ListNode dummy(0);
        ListNode* curr = head;
        while (curr != nullptr) {
            ListNode* next = curr->next;
            ListNode* prev = &dummy;
            while (prev->next != nullptr && prev->next->val < curr->val) prev = prev->next;
            curr->next = prev->next;
            prev->next = curr;
            curr = next;
        }
        return dummy.next;
    }
};
*/

/*
Better Approach

class Solution {
public:
    ListNode* sortList(ListNode* head) {
        vector<int> values;
        for (ListNode* curr = head; curr != nullptr; curr = curr->next) values.push_back(curr->val);
        sort(values.begin(), values.end());
        int i = 0;
        for (ListNode* curr = head; curr != nullptr; curr = curr->next) curr->val = values[i++];
        return head;
    }
};
*/

class Solution {
public:
    ListNode* sortList(ListNode* head) {
        if (head == nullptr || head->next == nullptr) return head;
        ListNode* middle = findMiddle(head);
        ListNode* right = middle->next;
        middle->next = nullptr;
        ListNode* left = sortList(head);
        right = sortList(right);
        return merge(left, right);
    }

    ListNode* findMiddle(ListNode* head) {
        ListNode* slow = head;
        ListNode* fast = head->next;
        while (fast != nullptr && fast->next != nullptr) {
            slow = slow->next;
            fast = fast->next->next;
        }
        return slow;
    }

    ListNode* merge(ListNode* left, ListNode* right) {
        ListNode dummy(0);
        ListNode* tail = &dummy;
        while (left != nullptr && right != nullptr) {
            if (left->val <= right->val) {
                tail->next = left;
                left = left->next;
            } else {
                tail->next = right;
                right = right->next;
            }
            tail = tail->next;
        }
        tail->next = left != nullptr ? left : right;
        return dummy.next;
    }
};