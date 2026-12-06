/*
Brute Force

public class Solution {
    public string DecryptMessage(string s) {
        var result = new StringBuilder();
        foreach (var token in s.Split(' ')) {
            int pos = token.IndexOf('#');
            char[] letters = token.Substring(0, pos).ToCharArray();
            long key = long.Parse(token.Substring(pos + 1)) % 26;
            for (int i = 0; i < letters.Length; i++)
                for (long step = 0; step < key; step++)
                    letters[i] = letters[i] == 'a' ? 'z' : (char)(letters[i] - 1);
            if (result.Length > 0) result.Append(' ');
            result.Append(letters);
        }
        return result.ToString();
    }
}
*/

/*
Better Approach

public class Solution {
    public string DecryptMessage(string s) {
        var words = new List<string>();
        foreach (var token in s.Split(' ')) {
            var parts = token.Split('#');
            int shift = (int)(long.Parse(parts[1]) % 26);
            var word = new StringBuilder();
            foreach (char c in parts[0]) word.Append((char)('a' + (c - 'a' - shift + 26) % 26));
            words.Add(word.ToString());
        }
        return string.Join(" ", words);
    }
}
*/

public class Solution {
    public string DecryptMessage(string s) {
        var result = new StringBuilder();
        int n = s.Length, i = 0;
        while (i < n) {
            int start = i;
            while (s[i] != '#') i++;
            int end = i++;
            int shift = 0;
            while (i < n && s[i] != ' ') shift = (shift * 10 + (s[i++] - '0')) % 26;
            if (result.Length > 0) result.Append(' ');
            for (int j = start; j < end; j++) result.Append((char)('a' + (s[j] - 'a' - shift + 26) % 26));
            i++;
        }
        return result.ToString();
    }
}
