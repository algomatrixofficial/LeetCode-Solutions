=begin
Brute Force

def count_subarrays(nums)
  n = nums.size
  count = 0
  (0...n).each do |i|
    ((i + 1)...n).each do |j|
      if nums[j] == nums[i]
        count += 1
        break
      end
    end
  end
  count
end
=end

def count_subarrays(nums)
  seen = {}
  count = 0
  nums.each do |x|
    if seen[x]
      count += 1
    else
      seen[x] = true
    end
  end
  count
end
