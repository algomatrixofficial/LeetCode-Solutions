/*
Brute Force

class Solution {
    val vals = intArrayOf(1000000000, 1000000, 1000, 100, 90, 80, 70, 60, 50, 40, 30, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1)
    val words = arrayOf("Billion", "Million", "Thousand", "Hundred", "Ninety", "Eighty", "Seventy", "Sixty", "Fifty", "Forty", "Thirty", "Twenty", "Nineteen", "Eighteen", "Seventeen", "Sixteen", "Fifteen", "Fourteen", "Thirteen", "Twelve", "Eleven", "Ten", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One")

    fun go(n: Int): String {
        for (i in vals.indices) {
            if (n >= vals[i]) {
                var res = (if (vals[i] >= 100) go(n / vals[i]) + " " else "") + words[i]
                if (n % vals[i] != 0) res += " " + go(n % vals[i])
                return res
            }
        }
        return ""
    }

    fun numberToWords(num: Int): String = if (num == 0) "Zero" else go(num)
}
*/

/*
Better Approach

class Solution {
    val below20 = arrayOf("", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen")
    val tens = arrayOf("", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety")

    fun helper(n: Int): String = when {
        n == 0 -> ""
        n < 20 -> below20[n]
        n < 100 -> tens[n / 10] + (if (n % 10 != 0) " " + below20[n % 10] else "")
        n < 1000 -> below20[n / 100] + " Hundred" + (if (n % 100 != 0) " " + helper(n % 100) else "")
        n < 1000000 -> helper(n / 1000) + " Thousand" + (if (n % 1000 != 0) " " + helper(n % 1000) else "")
        n < 1000000000 -> helper(n / 1000000) + " Million" + (if (n % 1000000 != 0) " " + helper(n % 1000000) else "")
        else -> helper(n / 1000000000) + " Billion" + (if (n % 1000000000 != 0) " " + helper(n % 1000000000) else "")
    }

    fun numberToWords(num: Int): String = if (num == 0) "Zero" else helper(num)
}
*/

class Solution {
    fun numberToWords(num: Int): String {
        if (num == 0) return "Zero"
        val below20 = arrayOf("", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen")
        val tens = arrayOf("", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety")
        val scales = arrayOf("", "Thousand", "Million", "Billion")
        val parts = ArrayDeque<String>()
        var n = num
        var idx = 0
        while (n > 0) {
            val chunk = n % 1000
            if (chunk != 0) {
                val words = mutableListOf<String>()
                if (chunk >= 100) {
                    words.add(below20[chunk / 100])
                    words.add("Hundred")
                }
                val r = chunk % 100
                if (r >= 20) {
                    words.add(tens[r / 10])
                    if (r % 10 != 0) words.add(below20[r % 10])
                } else if (r > 0) {
                    words.add(below20[r])
                }
                if (idx > 0) words.add(scales[idx])
                parts.addFirst(words.joinToString(" "))
            }
            n /= 1000
            idx++
        }
        return parts.joinToString(" ")
    }
}
