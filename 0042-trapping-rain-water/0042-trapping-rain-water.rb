=begin
Brute Force

def trap(height)
  n = height.length
  total = 0
  (0...n).each do |i|
    left_max = height[0..i].max
    right_max = height[i...n].max
    total += [left_max, right_max].min - height[i]
  end
  total
end
=end

=begin
Better Approach

def trap(height)
  n = height.length
  prefix_max = Array.new(n, 0)
  suffix_max = Array.new(n, 0)
  prefix_max[0] = height[0]
  (1...n).each { |i| prefix_max[i] = [prefix_max[i - 1], height[i]].max }
  suffix_max[n - 1] = height[n - 1]
  (n - 2).downto(0) { |i| suffix_max[i] = [suffix_max[i + 1], height[i]].max }
  (0...n).sum { |i| [prefix_max[i], suffix_max[i]].min - height[i] }
end
=end

def trap(height)
  left = 0
  right = height.length - 1
  left_max = right_max = total = 0
  while left < right
    if height[left] <= height[right]
      if left_max > height[left]
        total += left_max - height[left]
      else
        left_max = height[left]
      end
      left += 1
    else
      if right_max > height[right]
        total += right_max - height[right]
      else
        right_max = height[right]
      end
      right -= 1
    end
  end
  total
end