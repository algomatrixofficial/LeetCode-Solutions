/*
Brute Force

func numberToWords(num int) string {
    vals := []int{1000000000, 1000000, 1000, 100, 90, 80, 70, 60, 50, 40, 30, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1}
    words := []string{"Billion", "Million", "Thousand", "Hundred", "Ninety", "Eighty", "Seventy", "Sixty", "Fifty", "Forty", "Thirty", "Twenty", "Nineteen", "Eighteen", "Seventeen", "Sixteen", "Fifteen", "Fourteen", "Thirteen", "Twelve", "Eleven", "Ten", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"}
    var gofn func(n int) string
    gofn = func(n int) string {
        for i, v := range vals {
            if n >= v {
                res := words[i]
                if v >= 100 {
                    res = gofn(n/v) + " " + res
                }
                if n%v != 0 {
                    res += " " + gofn(n%v)
                }
                return res
            }
        }
        return ""
    }
    if num == 0 {
        return "Zero"
    }
    return gofn(num)
}
*/

/*
Better Approach

func numberToWords(num int) string {
    below20 := []string{"", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"}
    tens := []string{"", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"}
    var helper func(n int) string
    helper = func(n int) string {
        switch {
        case n == 0:
            return ""
        case n < 20:
            return below20[n]
        case n < 100:
            if n%10 != 0 {
                return tens[n/10] + " " + below20[n%10]
            }
            return tens[n/10]
        }
        v, w := 100, "Hundred"
        if n >= 1000000000 {
            v, w = 1000000000, "Billion"
        } else if n >= 1000000 {
            v, w = 1000000, "Million"
        } else if n >= 1000 {
            v, w = 1000, "Thousand"
        }
        res := helper(n/v) + " " + w
        if n%v != 0 {
            res += " " + helper(n%v)
        }
        return res
    }
    if num == 0 {
        return "Zero"
    }
    return helper(num)
}
*/

func numberToWords(num int) string {
    if num == 0 {
        return "Zero"
    }
    below20 := []string{"", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"}
    tens := []string{"", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"}
    scales := []string{"", "Thousand", "Million", "Billion"}
    parts := []string{}
    for idx := 0; num > 0; idx, num = idx+1, num/1000 {
        chunk := num % 1000
        if chunk == 0 {
            continue
        }
        words := []string{}
        if chunk >= 100 {
            words = append(words, below20[chunk/100], "Hundred")
        }
        r := chunk % 100
        if r >= 20 {
            words = append(words, tens[r/10])
            if r%10 != 0 {
                words = append(words, below20[r%10])
            }
        } else if r > 0 {
            words = append(words, below20[r])
        }
        if idx > 0 {
            words = append(words, scales[idx])
        }
        parts = append([]string{strings.Join(words, " ")}, parts...)
    }
    return strings.Join(parts, " ")
}
