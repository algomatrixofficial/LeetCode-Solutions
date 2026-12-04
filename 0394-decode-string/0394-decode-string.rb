=begin
Brute Force

def decode_string(s)
    while s.include?(']')
        close = s.index(']')
        open = s.rindex('[', close)
        start = open
        start -= 1 while start > 0 && s[start - 1] =~ /\d/
        k = s[start...open].to_i
        s = s[0...start] + s[open + 1...close] * k + s[close + 1..]
    end
    s
end
=end

=begin
Better Approach

def decode_string(s)
    i = 0
    decode = lambda do
        res = ''
        while i < s.size && s[i] != ']'
            if s[i] =~ /\d/
                k = 0
                while s[i] =~ /\d/
                    k = k * 10 + s[i].to_i
                    i += 1
                end
                i += 1
                inner = decode.call
                i += 1
                res += inner * k
            else
                res += s[i]
                i += 1
            end
        end
        res
    end
    decode.call
end
=end

def decode_string(s)
    stack = []
    cur = ''
    k = 0
    s.each_char do |c|
        if c >= '0' && c <= '9'
            k = k * 10 + c.to_i
        elsif c == '['
            stack << [cur, k]
            cur = ''
            k = 0
        elsif c == ']'
            prev, times = stack.pop
            cur = prev + cur * times
        else
            cur += c
        end
    end
    cur
end
