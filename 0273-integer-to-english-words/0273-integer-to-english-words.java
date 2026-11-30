/*
Brute Force

class Solution {
    int[] vals = {1000000000, 1000000, 1000, 100, 90, 80, 70, 60, 50, 40, 30, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1};
    String[] words = {"Billion", "Million", "Thousand", "Hundred", "Ninety", "Eighty", "Seventy", "Sixty", "Fifty", "Forty", "Thirty", "Twenty",
        "Nineteen", "Eighteen", "Seventeen", "Sixteen", "Fifteen", "Fourteen", "Thirteen", "Twelve", "Eleven", "Ten",
        "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"};

    String go(int n) {
        for (int i = 0; i < vals.length; i++) {
            if (n >= vals[i]) {
                String res = (vals[i] >= 100 ? go(n / vals[i]) + " " : "") + words[i];
                if (n % vals[i] != 0) res += " " + go(n % vals[i]);
                return res;
            }
        }
        return "";
    }

    public String numberToWords(int num) {
        return num == 0 ? "Zero" : go(num);
    }
}
*/

/*
Better Approach

class Solution {
    String[] below20 = {"", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten",
        "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"};
    String[] tens = {"", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"};

    String helper(int n) {
        if (n == 0) return "";
        if (n < 20) return below20[n];
        if (n < 100) return tens[n / 10] + (n % 10 != 0 ? " " + below20[n % 10] : "");
        if (n < 1000) return below20[n / 100] + " Hundred" + (n % 100 != 0 ? " " + helper(n % 100) : "");
        if (n < 1000000) return helper(n / 1000) + " Thousand" + (n % 1000 != 0 ? " " + helper(n % 1000) : "");
        if (n < 1000000000) return helper(n / 1000000) + " Million" + (n % 1000000 != 0 ? " " + helper(n % 1000000) : "");
        return helper(n / 1000000000) + " Billion" + (n % 1000000000 != 0 ? " " + helper(n % 1000000000) : "");
    }

    public String numberToWords(int num) {
        return num == 0 ? "Zero" : helper(num);
    }
}
*/

class Solution {
    public String numberToWords(int num) {
        if (num == 0) return "Zero";
        String[] below20 = {"", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten",
            "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"};
        String[] tens = {"", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"};
        String[] scales = {"", "Thousand", "Million", "Billion"};
        String res = "";
        for (int idx = 0; num > 0; idx++, num /= 1000) {
            int chunk = num % 1000;
            if (chunk == 0) continue;
            List<String> words = new ArrayList<>();
            if (chunk >= 100) {
                words.add(below20[chunk / 100]);
                words.add("Hundred");
            }
            int r = chunk % 100;
            if (r >= 20) {
                words.add(tens[r / 10]);
                if (r % 10 != 0) words.add(below20[r % 10]);
            } else if (r > 0) {
                words.add(below20[r]);
            }
            if (idx > 0) words.add(scales[idx]);
            String part = String.join(" ", words);
            res = res.isEmpty() ? part : part + " " + res;
        }
        return res;
    }
}
