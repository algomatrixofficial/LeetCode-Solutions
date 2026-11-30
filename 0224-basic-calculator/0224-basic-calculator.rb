=begin
Brute Force

def calculate(s)
    i = 0
    parse = lambda do
        res, sign = 0, 1
        while i < s.size
            c = s[i]
            if c =~ /\d/
                num = 0
                while i < s.size && s[i] =~ /\d/
                    num = num * 10 + s[i].to_i
                    i += 1
                end
                res += sign * num
                next
            end
            if c == '+'
                sign = 1
            elsif c == '-'
                sign = -1
            elsif c == '('
                i += 1
                res += sign * parse.call
                next
            elsif c == ')'
                i += 1
                return res
            end
            i += 1
        end
        res
    end
    parse.call
end
=end

=begin
Better Approach

def calculate(s)
    signs = [1]
    sign = 1
    res = 0
    i = 0
    while i < s.size
        c = s[i]
        if c == '+'
            sign = signs[-1]
        elsif c == '-'
            sign = -signs[-1]
        elsif c == '('
            signs << sign
        elsif c == ')'
            signs.pop
        elsif c =~ /\d/
            num = 0
            while i < s.size && s[i] =~ /\d/
                num = num * 10 + s[i].to_i
                i += 1
            end
            res += sign * num
            next
        end
        i += 1
    end
    res
end
=end

def calculate(s)
    st = []
    res = 0
    sign = 1
    num = 0
    s.each_char do |c|
        if c >= '0' && c <= '9'
            num = num * 10 + c.ord - 48
        elsif c == '+' || c == '-'
            res += sign * num
            num = 0
            sign = c == '+' ? 1 : -1
        elsif c == '('
            st << res << sign
            res = 0
            sign = 1
        elsif c == ')'
            res += sign * num
            num = 0
            res *= st.pop
            res += st.pop
        end
    end
    res + sign * num
end
