=begin
Brute Force

def extremum_ratio_sum(nums)
  n = nums.size
  total = 0
  (0...n).each do |i|
    mx = mn = nums[i]
    (i...n).each do |j|
      mx = nums[j] if nums[j] > mx
      mn = nums[j] if nums[j] < mn
      total += mn / mx
    end
  end
  total
end
=end

def extremum_ratio_sum(nums)
  total = 0
  run = 0
  nums.each_with_index do |x, i|
    run = i > 0 && x == nums[i - 1] ? run + 1 : 1
    total += run
  end
  total
end
