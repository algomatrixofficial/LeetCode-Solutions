/*
Brute Force

func calculate(s string) int {
    i := 0
    var parse func() int
    parse = func() int {
        res, sign := 0, 1
        for i < len(s) {
            c := s[i]
            if c >= '0' && c <= '9' {
                num := 0
                for i < len(s) && s[i] >= '0' && s[i] <= '9' {
                    num = num*10 + int(s[i]-'0')
                    i++
                }
                res += sign * num
                continue
            }
            if c == '+' {
                sign = 1
            } else if c == '-' {
                sign = -1
            } else if c == '(' {
                i++
                res += sign * parse()
                continue
            } else if c == ')' {
                i++
                return res
            }
            i++
        }
        return res
    }
    return parse()
}
*/

/*
Better Approach

func calculate(s string) int {
    signs := []int{1}
    sign, res := 1, 0
    for i := 0; i < len(s); i++ {
        c := s[i]
        switch {
        case c == '+':
            sign = signs[len(signs)-1]
        case c == '-':
            sign = -signs[len(signs)-1]
        case c == '(':
            signs = append(signs, sign)
        case c == ')':
            signs = signs[:len(signs)-1]
        case c >= '0' && c <= '9':
            num := 0
            for i < len(s) && s[i] >= '0' && s[i] <= '9' {
                num = num*10 + int(s[i]-'0')
                i++
            }
            i--
            res += sign * num
        }
    }
    return res
}
*/

func calculate(s string) int {
    st := []int{}
    res, sign, num := 0, 1, 0
    for i := 0; i < len(s); i++ {
        c := s[i]
        switch {
        case c >= '0' && c <= '9':
            num = num*10 + int(c-'0')
        case c == '+' || c == '-':
            res += sign * num
            num = 0
            if c == '+' {
                sign = 1
            } else {
                sign = -1
            }
        case c == '(':
            st = append(st, res, sign)
            res, sign = 0, 1
        case c == ')':
            res += sign * num
            num = 0
            res *= st[len(st)-1]
            res += st[len(st)-2]
            st = st[:len(st)-2]
        }
    }
    return res + sign*num
}
