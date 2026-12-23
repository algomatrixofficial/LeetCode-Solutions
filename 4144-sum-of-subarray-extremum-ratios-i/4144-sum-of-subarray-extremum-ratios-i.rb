=begin
Brute Force

def extremum_ratio_sum(nums)
  n = nums.size
  total = 0.0
  (0...n).each do |i|
    (i...n).each do |j|
      sub = nums[i..j]
      total += sub.max.to_f / sub.min
    end
  end
  total
end
=end

def extremum_ratio_sum(nums)
  n = nums.size
  total = 0.0
  (0...n).each do |i|
    mx = mn = nums[i]
    (i...n).each do |j|
      mx = nums[j] if nums[j] > mx
      mn = nums[j] if nums[j] < mn
      total += mx.to_f / mn
    end
  end
  total
end
