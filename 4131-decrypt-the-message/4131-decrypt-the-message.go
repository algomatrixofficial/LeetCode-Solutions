/*
Brute Force

func decryptMessage(s string) string {
    words := []string{}
    for _, token := range strings.Split(s, " ") {
        pos := strings.IndexByte(token, '#')
        key, _ := strconv.ParseInt(token[pos+1:], 10, 64)
        key %= 26
        letters := []byte(token[:pos])
        for i := range letters {
            for step := int64(0); step < key; step++ {
                if letters[i] == 'a' {
                    letters[i] = 'z'
                } else {
                    letters[i]--
                }
            }
        }
        words = append(words, string(letters))
    }
    return strings.Join(words, " ")
}
*/

/*
Better Approach

func decryptMessage(s string) string {
    tokens := strings.Fields(s)
    words := make([]string, len(tokens))
    for idx, token := range tokens {
        parts := strings.Split(token, "#")
        key, _ := strconv.ParseInt(parts[1], 10, 64)
        shift := int(key % 26)
        b := []byte(parts[0])
        for i := range b {
            b[i] = byte('a' + (int(b[i]-'a')-shift+26)%26)
        }
        words[idx] = string(b)
    }
    return strings.Join(words, " ")
}
*/

func decryptMessage(s string) string {
    result := make([]byte, 0, len(s))
    n, i := len(s), 0
    for i < n {
        start := i
        for s[i] != '#' {
            i++
        }
        end := i
        i++
        shift := 0
        for i < n && s[i] != ' ' {
            shift = (shift*10 + int(s[i]-'0')) % 26
            i++
        }
        if len(result) > 0 {
            result = append(result, ' ')
        }
        for j := start; j < end; j++ {
            result = append(result, byte('a'+(int(s[j]-'a')-shift+26)%26))
        }
        i++
    }
    return string(result)
}
