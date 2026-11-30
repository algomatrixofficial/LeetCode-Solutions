=begin
Brute Force

def count_digit_one(n)
    (1..n).sum { |i| i.to_s.count('1') }
end
=end

=begin
Better Approach

def count_digit_one(n)
    return 0 if n <= 0
    return 1 if n < 10
    p = 10 ** (n.to_s.size - 1)
    first, rest = n.divmod(p)
    lead = first == 1 ? rest + 1 : p
    lead + first * count_digit_one(p - 1) + count_digit_one(rest)
end
=end

def count_digit_one(n)
    count = 0
    m = 1
    while m <= n
        a, b = n.divmod(m)
        count += (a + 8) / 10 * m + (a % 10 == 1 ? b + 1 : 0)
        m *= 10
    end
    count
end
