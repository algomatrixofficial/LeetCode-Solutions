=begin
Brute Force

def is_power_of_four(n)
    return false if n <= 0
    n /= 4 while n % 4 == 0
    n == 1
end
=end

=begin
Better Approach

def is_power_of_four(n)
    return false if n <= 0
    return true if n == 1
    n % 4 == 0 && is_power_of_four(n / 4)
end
=end

def is_power_of_four(n)
    n > 0 && n & (n - 1) == 0 && n & 0x55555555 != 0
end
