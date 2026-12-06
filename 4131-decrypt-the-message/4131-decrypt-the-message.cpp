/*
Brute Force

class Solution {
public:
    string decryptMessage(string s) {
        string result, word;
        stringstream ss(s);
        string token;
        while (ss >> token) {
            int pos = token.find('#');
            string letters = token.substr(0, pos);
            long long key = stoll(token.substr(pos + 1)) % 26;
            for (char& c : letters)
                for (long long step = 0; step < key; step++)
                    c = c == 'a' ? 'z' : c - 1;
            if (!result.empty()) result += ' ';
            result += letters;
        }
        return result;
    }
};
*/

/*
Better Approach

class Solution {
public:
    string decryptMessage(string s) {
        vector<string> words;
        stringstream ss(s);
        string token;
        while (ss >> token) {
            int pos = token.find('#');
            int shift = stoll(token.substr(pos + 1)) % 26;
            string word = token.substr(0, pos);
            for (char& c : word) c = 'a' + (c - 'a' - shift + 26) % 26;
            words.push_back(word);
        }
        string result;
        for (int i = 0; i < words.size(); i++) {
            if (i) result += ' ';
            result += words[i];
        }
        return result;
    }
};
*/

class Solution {
public:
    string decryptMessage(string s) {
        string result;
        int n = s.size(), i = 0;
        while (i < n) {
            int start = i;
            while (s[i] != '#') i++;
            int end = i++;
            int shift = 0;
            while (i < n && s[i] != ' ') shift = (shift * 10 + (s[i++] - '0')) % 26;
            if (!result.empty()) result += ' ';
            for (int j = start; j < end; j++) result += char('a' + (s[j] - 'a' - shift + 26) % 26);
            i++;
        }
        return result;
    }
};
