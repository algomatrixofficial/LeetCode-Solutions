/*
Brute Force

func isValid(s string) bool {
    b := []byte(s)
    found := true
    for found {
        found = false
        for i := 0; i+1 < len(b); i++ {
            two := string(b[i : i+2])
            if two == "()" || two == "[]" || two == "{}" {
                b = append(b[:i], b[i+2:]...)
                found = true
                break
            }
        }
    }
    return len(b) == 0
}
*/

/*
Better Approach

func isValid(s string) bool {
    stack := []byte{}
    for i := 0; i < len(s); i++ {
        val := s[i]
        if val == '(' || val == '[' || val == '{' {
            stack = append(stack, val)
        } else {
            if len(stack) == 0 {
                return false
            }
            two := string([]byte{stack[len(stack)-1], val})
            stack = stack[:len(stack)-1]
            if two != "()" && two != "[]" && two != "{}" {
                return false
            }
        }
    }
    return len(stack) == 0
}
*/

func isValid(s string) bool {
    if len(s)%2 == 1 {
        return false
    }
    stack := []byte{}
    for i := 0; i < len(s); i++ {
        switch val := s[i]; val {
        case '(':
            stack = append(stack, ')')
        case '[':
            stack = append(stack, ']')
        case '{':
            stack = append(stack, '}')
        default:
            if len(stack) == 0 || stack[len(stack)-1] != val {
                return false
            }
            stack = stack[:len(stack)-1]
        }
    }
    return len(stack) == 0
}
