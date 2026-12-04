/*
Brute Force

func decodeString(s string) string {
    for strings.Contains(s, "]") {
        close := strings.Index(s, "]")
        open := strings.LastIndex(s[:close], "[")
        start := open
        for start > 0 && s[start-1] >= '0' && s[start-1] <= '9' {
            start--
        }
        k, _ := strconv.Atoi(s[start:open])
        s = s[:start] + strings.Repeat(s[open+1:close], k) + s[close+1:]
    }
    return s
}
*/

/*
Better Approach

func decodeString(s string) string {
    i := 0
    var decode func() string
    decode = func() string {
        var sb strings.Builder
        for i < len(s) && s[i] != ']' {
            if s[i] >= '0' && s[i] <= '9' {
                k := 0
                for s[i] >= '0' && s[i] <= '9' {
                    k = k*10 + int(s[i]-'0')
                    i++
                }
                i++
                inner := decode()
                i++
                sb.WriteString(strings.Repeat(inner, k))
            } else {
                sb.WriteByte(s[i])
                i++
            }
        }
        return sb.String()
    }
    return decode()
}
*/

func decodeString(s string) string {
    counts := []int{}
    strs := []string{}
    cur := ""
    k := 0
    for i := 0; i < len(s); i++ {
        c := s[i]
        switch {
        case c >= '0' && c <= '9':
            k = k*10 + int(c-'0')
        case c == '[':
            counts = append(counts, k)
            strs = append(strs, cur)
            k = 0
            cur = ""
        case c == ']':
            prev := strs[len(strs)-1]
            strs = strs[:len(strs)-1]
            times := counts[len(counts)-1]
            counts = counts[:len(counts)-1]
            cur = prev + strings.Repeat(cur, times)
        default:
            cur += string(c)
        }
    }
    return cur
}
