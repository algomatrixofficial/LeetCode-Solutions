=begin
Brute Force

def sort_array(nums, pre, cost)
  start = nums.dup
  goal = nums.sort
  dist = { start => Float::INFINITY }
  states = [start]
  idx = 0
  while idx < states.size
    pre.each do |p|
      t = states[idx][0, p].reverse + states[idx][p..]
      next if dist.key?(t)
      dist[t] = Float::INFINITY
      states << t
    end
    idx += 1
  end
  return -1 unless dist.key?(goal)
  dist[start] = 0
  changed = true
  while changed
    changed = false
    states.each do |s|
      next if dist[s] == Float::INFINITY
      pre.each_with_index do |p, k|
        t = s[0, p].reverse + s[p..]
        if dist[s] + cost[k] < dist[t]
          dist[t] = dist[s] + cost[k]
          changed = true
        end
      end
    end
  end
  dist[goal]
end
=end

=begin
Better Approach

def sort_array(nums, pre, cost)
  start = nums.dup
  goal = nums.sort
  heap = [[0, start]]
  push = lambda do |item|
    heap << item
    i = heap.size - 1
    while i > 0
      parent = (i - 1) / 2
      break if heap[parent][0] <= heap[i][0]
      heap[parent], heap[i] = heap[i], heap[parent]
      i = parent
    end
  end
  pop = lambda do
    top = heap[0]
    last = heap.pop
    unless heap.empty?
      heap[0] = last
      i = 0
      loop do
        l = 2 * i + 1
        r = l + 1
        m = i
        m = l if l < heap.size && heap[l][0] < heap[m][0]
        m = r if r < heap.size && heap[r][0] < heap[m][0]
        break if m == i
        heap[m], heap[i] = heap[i], heap[m]
        i = m
      end
    end
    top
  end
  dist = { start => 0 }
  until heap.empty?
    d, s = pop.call
    return d if s == goal
    next if d > dist[s]
    pre.each_with_index do |p, k|
      t = s[0, p].reverse + s[p..]
      nd = d + cost[k]
      if dist[t].nil? || nd < dist[t]
        dist[t] = nd
        push.call([nd, t])
      end
    end
  end
  -1
end
=end

def sort_array(nums, pre, cost)
  flip = lambda do |s, p|
    low = s & ((1 << (3 * p)) - 1)
    res = s ^ low
    p.times { |i| res |= ((low >> (3 * i)) & 7) << (3 * (p - 1 - i)) }
    res
  end
  start = 0
  goal = 0
  nums.each_with_index do |v, i|
    start |= v << (3 * i)
    goal |= i << (3 * i)
  end
  heap = [[0, start]]
  push = lambda do |item|
    heap << item
    i = heap.size - 1
    while i > 0
      parent = (i - 1) / 2
      break if heap[parent][0] <= heap[i][0]
      heap[parent], heap[i] = heap[i], heap[parent]
      i = parent
    end
  end
  pop = lambda do
    top = heap[0]
    last = heap.pop
    unless heap.empty?
      heap[0] = last
      i = 0
      loop do
        l = 2 * i + 1
        r = l + 1
        m = i
        m = l if l < heap.size && heap[l][0] < heap[m][0]
        m = r if r < heap.size && heap[r][0] < heap[m][0]
        break if m == i
        heap[m], heap[i] = heap[i], heap[m]
        i = m
      end
    end
    top
  end
  dist = { start => 0 }
  until heap.empty?
    d, s = pop.call
    return d if s == goal
    next if d > dist[s]
    pre.each_with_index do |p, k|
      t = flip.call(s, p)
      nd = d + cost[k]
      if dist[t].nil? || nd < dist[t]
        dist[t] = nd
        push.call([nd, t])
      end
    end
  end
  -1
end
