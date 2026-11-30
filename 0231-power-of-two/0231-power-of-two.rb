=begin
Brute Force

def is_power_of_two(n)
    return false if n <= 0
    n /= 2 while n % 2 == 0
    n == 1
end
=end

=begin
Better Approach

def is_power_of_two(n)
    return false if n <= 0
    return true if n == 1
    n % 2 == 0 && is_power_of_two(n / 2)
end
=end

def is_power_of_two(n)
    n > 0 && n & (n - 1) == 0
end
