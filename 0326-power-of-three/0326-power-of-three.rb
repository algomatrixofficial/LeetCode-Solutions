=begin
Brute Force

def is_power_of_three(n)
    return false if n <= 0
    n /= 3 while n % 3 == 0
    n == 1
end
=end

=begin
Better Approach

def is_power_of_three(n)
    return false if n <= 0
    return true if n == 1
    n % 3 == 0 && is_power_of_three(n / 3)
end
=end

def is_power_of_three(n)
    n > 0 && 1162261467 % n == 0
end
