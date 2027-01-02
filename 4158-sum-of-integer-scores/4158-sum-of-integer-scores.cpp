class Solution {
public:
    // Brute Force
    // int sumOfScores(vector<int>& nums) {
    //     int total = 0;
    //     for (int x : nums) {
    //         string s = to_string(x);
    //         for (int i = 0; i < s.size(); i++)
    //             for (int j = 0; j < s.size(); j++)
    //                 if (j != i && s[j] == s[i]) { total += s[i] - '0'; break; }
    //     }
    //     return total;
    // }

    // Better
    // int sumOfScores(vector<int>& nums) {
    //     int total = 0;
    //     for (int x : nums) {
    //         string s = to_string(x);
    //         sort(s.begin(), s.end());
    //         for (int start = 0, end = 0; start < s.size(); start = end) {
    //             while (end < s.size() && s[end] == s[start]) end++;
    //             if (end - start >= 2) total += (s[start] - '0') * (end - start);
    //         }
    //     }
    //     return total;
    // }

    // Optimized
    int scoresSum(vector<int>& nums) {
        int total = 0;
        for (int x : nums) {
            int count[10] = {0};
            for (; x > 0; x /= 10) count[x % 10]++;
            for (int d = 1; d <= 9; d++)
                if (count[d] >= 2) total += d * count[d];
        }
        return total;
    }
};