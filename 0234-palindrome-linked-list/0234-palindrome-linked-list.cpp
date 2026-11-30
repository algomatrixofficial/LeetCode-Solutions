/*
Brute Force

class Solution {
public:
    bool isPalindrome(ListNode* head) {
        vector<int> v;
        for (ListNode* p = head; p; p = p->next) v.push_back(p->val);
        vector<int> r(v.rbegin(), v.rend());
        return v == r;
    }
};
*/

/*
Better Approach

class Solution {
public:
    bool isPalindrome(ListNode* head) {
        stack<int> st;
        for (ListNode* p = head; p; p = p->next) st.push(p->val);
        for (ListNode* p = head; p; p = p->next) {
            if (p->val != st.top()) return false;
            st.pop();
        }
        return true;
    }
};
*/

class Solution {
public:
    bool isPalindrome(ListNode* head) {
        ListNode* slow = head;
        ListNode* fast = head;
        while (fast && fast->next) {
            slow = slow->next;
            fast = fast->next->next;
        }
        ListNode* prev = nullptr;
        while (slow) {
            ListNode* nxt = slow->next;
            slow->next = prev;
            prev = slow;
            slow = nxt;
        }
        for (ListNode* a = head, *b = prev; b; a = a->next, b = b->next) {
            if (a->val != b->val) return false;
        }
        return true;
    }
};
