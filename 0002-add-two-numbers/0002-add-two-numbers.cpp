/*
Brute Force

class Solution {
public:
    ListNode* addTwoNumbers(ListNode* l1, ListNode* l2) {
        vector<int> a, b, sum;
        for (ListNode* p = l1; p; p = p->next) a.push_back(p->val);
        for (ListNode* p = l2; p; p = p->next) b.push_back(p->val);
        int carry = 0;
        for (size_t i = 0; i < max(a.size(), b.size()); i++) {
            int s = carry;
            if (i < a.size()) s += a[i];
            if (i < b.size()) s += b[i];
            sum.push_back(s % 10);
            carry = s / 10;
        }
        if (carry) sum.push_back(carry);
        ListNode dummy(0);
        ListNode* cur = &dummy;
        for (int d : sum) {
            cur->next = new ListNode(d);
            cur = cur->next;
        }
        return dummy.next;
    }
};
*/

/*
Better Approach

class Solution {
public:
    ListNode* add(ListNode* a, ListNode* b, int carry) {
        if (!a && !b && !carry) return nullptr;
        int s = carry + (a ? a->val : 0) + (b ? b->val : 0);
        ListNode* node = new ListNode(s % 10);
        node->next = add(a ? a->next : nullptr, b ? b->next : nullptr, s / 10);
        return node;
    }

    ListNode* addTwoNumbers(ListNode* l1, ListNode* l2) {
        return add(l1, l2, 0);
    }
};
*/

class Solution {
public:
    ListNode* addTwoNumbers(ListNode* l1, ListNode* l2) {
        ListNode dummy(0);
        ListNode* cur = &dummy;
        int carry = 0;
        while (l1 || l2 || carry) {
            int s = carry;
            if (l1) {
                s += l1->val;
                l1 = l1->next;
            }
            if (l2) {
                s += l2->val;
                l2 = l2->next;
            }
            cur->next = new ListNode(s % 10);
            cur = cur->next;
            carry = s / 10;
        }
        return dummy.next;
    }
};
