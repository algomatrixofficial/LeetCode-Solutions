/*
Brute Force

class Solution {
public:
    vector<pair<int, string>> units = {
        {1000000000, "Billion"}, {1000000, "Million"}, {1000, "Thousand"}, {100, "Hundred"},
        {90, "Ninety"}, {80, "Eighty"}, {70, "Seventy"}, {60, "Sixty"}, {50, "Fifty"},
        {40, "Forty"}, {30, "Thirty"}, {20, "Twenty"}, {19, "Nineteen"}, {18, "Eighteen"},
        {17, "Seventeen"}, {16, "Sixteen"}, {15, "Fifteen"}, {14, "Fourteen"}, {13, "Thirteen"},
        {12, "Twelve"}, {11, "Eleven"}, {10, "Ten"}, {9, "Nine"}, {8, "Eight"}, {7, "Seven"},
        {6, "Six"}, {5, "Five"}, {4, "Four"}, {3, "Three"}, {2, "Two"}, {1, "One"}};

    string go(int n) {
        for (auto& [v, w] : units) {
            if (n >= v) {
                string res = (v >= 100 ? go(n / v) + " " : "") + w;
                if (n % v) res += " " + go(n % v);
                return res;
            }
        }
        return "";
    }

    string numberToWords(int num) {
        if (num == 0) return "Zero";
        return go(num);
    }
};
*/

/*
Better Approach

class Solution {
public:
    vector<string> below20 = {"", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten",
        "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"};
    vector<string> tens = {"", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"};

    string helper(int n) {
        if (n == 0) return "";
        if (n < 20) return below20[n];
        if (n < 100) return tens[n / 10] + (n % 10 ? " " + below20[n % 10] : "");
        if (n < 1000) return below20[n / 100] + " Hundred" + (n % 100 ? " " + helper(n % 100) : "");
        if (n < 1000000) return helper(n / 1000) + " Thousand" + (n % 1000 ? " " + helper(n % 1000) : "");
        if (n < 1000000000) return helper(n / 1000000) + " Million" + (n % 1000000 ? " " + helper(n % 1000000) : "");
        return helper(n / 1000000000) + " Billion" + (n % 1000000000 ? " " + helper(n % 1000000000) : "");
    }

    string numberToWords(int num) {
        return num == 0 ? "Zero" : helper(num);
    }
};
*/

class Solution {
public:
    string numberToWords(int num) {
        if (num == 0) return "Zero";
        vector<string> below20 = {"", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten",
            "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"};
        vector<string> tens = {"", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"};
        vector<string> scales = {"", "Thousand", "Million", "Billion"};
        string res;
        for (int idx = 0; num > 0; idx++, num /= 1000) {
            int chunk = num % 1000;
            if (chunk == 0) continue;
            vector<string> words;
            if (chunk >= 100) {
                words.push_back(below20[chunk / 100]);
                words.push_back("Hundred");
            }
            int r = chunk % 100;
            if (r >= 20) {
                words.push_back(tens[r / 10]);
                if (r % 10) words.push_back(below20[r % 10]);
            } else if (r > 0) {
                words.push_back(below20[r]);
            }
            if (idx > 0) words.push_back(scales[idx]);
            string part;
            for (auto& w : words) part += (part.empty() ? "" : " ") + w;
            res = res.empty() ? part : part + " " + res;
        }
        return res;
    }
};
