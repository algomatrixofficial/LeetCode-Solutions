=begin
Brute Force

def my_pow(x, n)
    if n < 0
        x = 1.0 / x
        n = -n
    end
    ans = 1.0
    n.times { ans *= x }
    ans
end
=end

=begin
Better Approach

def my_pow(x, n)
    return 1.0 / my_pow(x, -n) if n < 0
    return 1.0 if n == 0
    half = my_pow(x, n / 2)
    n.odd? ? half * half * x : half * half
end
=end

def my_pow(x, n)
    e = n.abs
    ans = 1.0
    while e > 0
        ans *= x if e & 1 == 1
        x *= x
        e >>= 1
    end
    n < 0 ? 1.0 / ans : ans
end
