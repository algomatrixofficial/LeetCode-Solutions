=begin
Brute Force

def min_operations(nums)
  a = nums.dup
  n = a.size
  ops = 0
  loop do
    i = 0
    i += 1 while i < n / 2 && a[i] == a[n - 1 - i]
    return ops if i == n / 2
    x = a[i]
    y = a[n - 1 - i]
    a.map! { |v| v == x ? y : v }
    ops += 1
  end
end
=end

=begin
Better Approach

def min_operations(nums)
  n = nums.size
  adj = Hash.new { |h, k| h[k] = [] }
  (n / 2).times do |i|
    x = nums[i]
    y = nums[n - 1 - i]
    next if x == y
    adj[x] << y
    adj[y] << x
  end
  seen = {}
  ops = 0
  adj.keys.each do |start|
    next if seen[start]
    seen[start] = true
    stack = [start]
    size = 0
    until stack.empty?
      v = stack.pop
      size += 1
      adj[v].each do |w|
        next if seen[w]
        seen[w] = true
        stack << w
      end
    end
    ops += size - 1
  end
  ops
end
=end

def min_operations(nums)
  parent = {}
  find = lambda do |x|
    parent[x] ||= x
    while parent[x] != x
      parent[x] = parent[parent[x]]
      x = parent[x]
    end
    x
  end
  n = nums.size
  ops = 0
  (n / 2).times do |i|
    a = find.call(nums[i])
    b = find.call(nums[n - 1 - i])
    next if a == b
    parent[a] = b
    ops += 1
  end
  ops
end
