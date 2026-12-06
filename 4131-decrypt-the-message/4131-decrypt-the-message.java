/*
Brute Force

class Solution {
    public String decryptMessage(String s) {
        StringBuilder result = new StringBuilder();
        for (String token : s.split(" ")) {
            int pos = token.indexOf('#');
            char[] letters = token.substring(0, pos).toCharArray();
            long key = Long.parseLong(token.substring(pos + 1)) % 26;
            for (int i = 0; i < letters.length; i++)
                for (long step = 0; step < key; step++)
                    letters[i] = letters[i] == 'a' ? 'z' : (char) (letters[i] - 1);
            if (result.length() > 0) result.append(' ');
            result.append(letters);
        }
        return result.toString();
    }
}
*/

/*
Better Approach

class Solution {
    public String decryptMessage(String s) {
        List<String> words = new ArrayList<>();
        for (String token : s.split(" ")) {
            String[] parts = token.split("#");
            int shift = (int) (Long.parseLong(parts[1]) % 26);
            StringBuilder word = new StringBuilder();
            for (char c : parts[0].toCharArray()) word.append((char) ('a' + (c - 'a' - shift + 26) % 26));
            words.add(word.toString());
        }
        return String.join(" ", words);
    }
}
*/

class Solution {
    public String decryptMessage(String s) {
        StringBuilder result = new StringBuilder();
        int n = s.length(), i = 0;
        while (i < n) {
            int start = i;
            while (s.charAt(i) != '#') i++;
            int end = i++;
            int shift = 0;
            while (i < n && s.charAt(i) != ' ') shift = (shift * 10 + (s.charAt(i++) - '0')) % 26;
            if (result.length() > 0) result.append(' ');
            for (int j = start; j < end; j++) result.append((char) ('a' + (s.charAt(j) - 'a' - shift + 26) % 26));
            i++;
        }
        return result.toString();
    }
}
