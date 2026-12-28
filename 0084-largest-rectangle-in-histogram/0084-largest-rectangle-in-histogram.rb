=begin
Brute Force

def largest_rectangle_area(heights)
  n = heights.size
  best = 0
  (0...n).each do |i|
    h = Float::INFINITY
    (i...n).each do |j|
      h = [h, heights[j]].min
      best = [best, h * (j - i + 1)].max
    end
  end
  best
end
=end

=begin
Better Approach

def largest_rectangle_area(heights)
  n = heights.size
  left = Array.new(n, -1)
  right = Array.new(n, n)
  st = []
  (0...n).each do |i|
    st.pop while !st.empty? && heights[st[-1]] >= heights[i]
    left[i] = st.empty? ? -1 : st[-1]
    st << i
  end
  st = []
  (n - 1).downto(0) do |i|
    st.pop while !st.empty? && heights[st[-1]] >= heights[i]
    right[i] = st.empty? ? n : st[-1]
    st << i
  end
  (0...n).map { |i| heights[i] * (right[i] - left[i] - 1) }.max
end
=end

def largest_rectangle_area(heights)
  n = heights.size
  st = []
  best = 0
  (0..n).each do |i|
    cur = i == n ? 0 : heights[i]
    while !st.empty? && heights[st[-1]] >= cur
      h = heights[st.pop]
      left = st.empty? ? -1 : st[-1]
      best = [best, h * (i - left - 1)].max
    end
    st << i
  end
  best
end
