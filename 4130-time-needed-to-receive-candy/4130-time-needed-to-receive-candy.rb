=begin
Brute Force

def candy_distribution(num_adults, num_children)
  adults = Array.new(num_adults, 0)
  children = Array.new(num_children, 0) + [1]
  t = 0
  loop do
    for_kids = 8
    for_adults = 4
    for_adults += for_kids - children.size if children.size < for_kids
    for_kids += for_adults - adults.size if adults.size < for_adults
    adults.shift([for_adults, adults.size].min)
    [for_kids, children.size].min.times do
      return t if children.shift == 1
    end
    t += 5
  end
end
=end

=begin
Better Approach

def candy_distribution(num_adults, num_children)
  adults = num_adults
  kids = num_children + 1
  t = 0
  loop do
    kids_get = [kids, 8 + [0, 4 - adults].max].min
    adults_get = [adults, 4 + [0, 8 - kids].max].min
    return t if kids_get >= kids
    kids -= kids_get
    adults -= adults_get
    t += 5
  end
end
=end

def candy_distribution(num_adults, num_children)
  kids = num_children + 1
  bags = [(kids + 7) / 8, (kids + num_adults + 11) / 12].min
  5 * (bags - 1)
end
