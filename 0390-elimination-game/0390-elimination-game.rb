=begin
Brute Force

def last_remaining(n)
    v = (1..n).to_a
    left = true
    while v.size > 1
        start = left || v.size.odd? ? 1 : 0
        v = v.each_with_index.select { |_, i| i >= start && (i - start).even? }.map(&:first)
        left = !left
    end
    v[0]
end
=end

=begin
Better Approach

def last_remaining(n)
    return 1 if n == 1
    2 * (n / 2 + 1 - last_remaining(n / 2))
end
=end

def last_remaining(n)
    head = step = 1
    remaining = n
    left = true
    while remaining > 1
        head += step if left || remaining.odd?
        remaining /= 2
        step *= 2
        left = !left
    end
    head
end
