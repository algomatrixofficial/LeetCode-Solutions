=begin
Brute Force

VALS = [1000000000, 1000000, 1000, 100, 90, 80, 70, 60, 50, 40, 30, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1]
WORDS = ["Billion", "Million", "Thousand", "Hundred", "Ninety", "Eighty", "Seventy", "Sixty", "Fifty", "Forty", "Thirty", "Twenty", "Nineteen", "Eighteen", "Seventeen", "Sixteen", "Fifteen", "Fourteen", "Thirteen", "Twelve", "Eleven", "Ten", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]

def go(n)
    VALS.each_with_index do |v, i|
        next if n < v
        res = (v >= 100 ? go(n / v) + " " : "") + WORDS[i]
        res += " " + go(n % v) if n % v != 0
        return res
    end
    ""
end

def number_to_words(num)
    num == 0 ? "Zero" : go(num)
end
=end

=begin
Better Approach

BELOW20 = ["", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"]
TENS = ["", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"]

def helper(n)
    return "" if n == 0
    return BELOW20[n] if n < 20
    return TENS[n / 10] + (n % 10 != 0 ? " " + BELOW20[n % 10] : "") if n < 100
    [[1000000000, "Billion"], [1000000, "Million"], [1000, "Thousand"], [100, "Hundred"]].each do |v, w|
        next if n < v
        head = v == 100 ? BELOW20[n / v] : helper(n / v)
        return head + " " + w + (n % v != 0 ? " " + helper(n % v) : "")
    end
end

def number_to_words(num)
    num == 0 ? "Zero" : helper(num)
end
=end

def number_to_words(num)
    return "Zero" if num == 0
    below20 = ["", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"]
    tens = ["", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"]
    scales = ["", "Thousand", "Million", "Billion"]
    parts = []
    idx = 0
    while num > 0
        chunk = num % 1000
        if chunk != 0
            words = []
            words.push(below20[chunk / 100], "Hundred") if chunk >= 100
            r = chunk % 100
            if r >= 20
                words << tens[r / 10]
                words << below20[r % 10] if r % 10 != 0
            elsif r > 0
                words << below20[r]
            end
            words << scales[idx] if idx > 0
            parts.unshift(words.join(" "))
        end
        num /= 1000
        idx += 1
    end
    parts.join(" ")
end
