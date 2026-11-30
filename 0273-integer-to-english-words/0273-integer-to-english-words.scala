/*
Brute Force

object Solution {
    val vals = Array(1000000000, 1000000, 1000, 100, 90, 80, 70, 60, 50, 40, 30, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1)
    val words = Array("Billion", "Million", "Thousand", "Hundred", "Ninety", "Eighty", "Seventy", "Sixty", "Fifty", "Forty", "Thirty", "Twenty", "Nineteen", "Eighteen", "Seventeen", "Sixteen", "Fifteen", "Fourteen", "Thirteen", "Twelve", "Eleven", "Ten", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One")

    def go(n: Int): String = {
        val i = vals.indexWhere(n >= _)
        if (i < 0) return ""
        val v = vals(i)
        val head = if (v >= 100) go(n / v) + " " else ""
        val tail = if (n % v != 0) " " + go(n % v) else ""
        head + words(i) + tail
    }

    def numberToWords(num: Int): String = if (num == 0) "Zero" else go(num)
}
*/

/*
Better Approach

object Solution {
    val below20 = Array("", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen")
    val tens = Array("", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety")

    def helper(n: Int): String = {
        if (n == 0) ""
        else if (n < 20) below20(n)
        else if (n < 100) tens(n / 10) + (if (n % 10 != 0) " " + below20(n % 10) else "")
        else if (n < 1000) below20(n / 100) + " Hundred" + (if (n % 100 != 0) " " + helper(n % 100) else "")
        else if (n < 1000000) helper(n / 1000) + " Thousand" + (if (n % 1000 != 0) " " + helper(n % 1000) else "")
        else if (n < 1000000000) helper(n / 1000000) + " Million" + (if (n % 1000000 != 0) " " + helper(n % 1000000) else "")
        else helper(n / 1000000000) + " Billion" + (if (n % 1000000000 != 0) " " + helper(n % 1000000000) else "")
    }

    def numberToWords(num: Int): String = if (num == 0) "Zero" else helper(num)
}
*/

object Solution {
    def numberToWords(num: Int): String = {
        if (num == 0) return "Zero"
        val below20 = Array("", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen")
        val tens = Array("", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety")
        val scales = Array("", "Thousand", "Million", "Billion")
        var parts = List[String]()
        var n = num
        var idx = 0
        while (n > 0) {
            val chunk = n % 1000
            if (chunk != 0) {
                val words = scala.collection.mutable.ArrayBuffer[String]()
                if (chunk >= 100) {
                    words += below20(chunk / 100)
                    words += "Hundred"
                }
                val r = chunk % 100
                if (r >= 20) {
                    words += tens(r / 10)
                    if (r % 10 != 0) words += below20(r % 10)
                } else if (r > 0) {
                    words += below20(r)
                }
                if (idx > 0) words += scales(idx)
                parts = words.mkString(" ") :: parts
            }
            n /= 1000
            idx += 1
        }
        parts.mkString(" ")
    }
}
