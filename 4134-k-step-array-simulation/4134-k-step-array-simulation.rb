=begin
Brute Force

def simulate_array(nums, k)
  a = nums.dup
  n = a.size
  k.times do
    updated = a.dup
    n.times do |i|
      updated[i] += 1 if i > 0 && a[i] > a[i - 1]
      updated[i] -= 1 if i < n - 1 && a[i] <= a[i + 1]
    end
    a = updated
  end
  a
end
=end

=begin
Better Approach

def simulate_array(nums, k)
  n = nums.size
  cur = nums.dup
  nxt = Array.new(n, 0)
  k.times do
    n.times do |i|
      d = 0
      d += 1 if i > 0 && cur[i] > cur[i - 1]
      d -= 1 if i < n - 1 && cur[i] <= cur[i + 1]
      nxt[i] = cur[i] + d
    end
    cur, nxt = nxt, cur
  end
  cur
end
=end

def simulate_array(nums, k)
  n = nums.size
  k.times do
    prev = nums[0]
    n.times do |i|
      cur = nums[i]
      d = 0
      d += 1 if i > 0 && cur > prev
      d -= 1 if i < n - 1 && cur <= nums[i + 1]
      prev = cur
      nums[i] = cur + d
    end
  end
  nums
end
