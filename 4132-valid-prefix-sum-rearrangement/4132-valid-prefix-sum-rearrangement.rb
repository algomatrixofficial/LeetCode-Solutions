=begin
Brute Force

def rearrange_array(nums, k)
  n = nums.size
  used = Array.new(n, false)
  order = []
  build = lambda do |sum|
    return true if order.size == n
    n.times do |i|
      next if used[i] || sum + nums[i] == k
      used[i] = true
      order << nums[i]
      return true if build.call(sum + nums[i])
      order.pop
      used[i] = false
    end
    false
  end
  build.call(0) ? order : []
end
=end

=begin
Better Approach

def rearrange_array(nums, k)
  valid = lambda do |a|
    sum = 0
    a.each do |x|
      sum += x
      return false if sum == k
    end
    true
  end
  a = nums.sort
  return a if valid.call(a)
  n = a.size
  (0...n).each do |i|
    (i + 1...n).each do |j|
      a[i], a[j] = a[j], a[i]
      return a if valid.call(a)
      a[i], a[j] = a[j], a[i]
    end
  end
  (0...n).each do |j|
    b = a[0...j] + a[j + 1..] + [a[j]]
    return b if valid.call(b)
  end
  []
end
=end

def rearrange_array(nums, k)
  a = nums.sort
  n = a.size
  return [] if a.sum == k
  sum = 0
  (0...n).each do |i|
    sum += a[i]
    break if sum > k
    next if sum < k
    (i + 1...n).each do |j|
      if a[j] != a[i]
        a[i], a[j] = a[j], a[i]
        return a
      end
    end
    (0...i).each do |j|
      if a[j] != a[i]
        v = a.delete_at(j)
        a << v
        return a
      end
    end
    return []
  end
  a
end
