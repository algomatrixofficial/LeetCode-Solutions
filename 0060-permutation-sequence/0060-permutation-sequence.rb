=begin
Brute Force

def get_permutation(n, k)
  a = (1..n).to_a
  (k - 1).times do
    i = n - 2
    i -= 1 while a[i] >= a[i + 1]
    j = n - 1
    j -= 1 while a[j] <= a[i]
    a[i], a[j] = a[j], a[i]
    a[(i + 1)..] = a[(i + 1)..].reverse
  end
  a.join
end
=end

=begin
Better Approach

def get_permutation(n, k)
  used = Array.new(n + 1, false)
  count = 0
  result = nil
  dfs = lambda do |path|
    if path.size == n
      count += 1
      if count == k
        result = path
        return true
      end
      return false
    end
    (1..n).each do |d|
      next if used[d]
      used[d] = true
      return true if dfs.call(path + d.to_s)
      used[d] = false
    end
    false
  end
  dfs.call('')
  result
end
=end

def get_permutation(n, k)
  fact = [1]
  (1..n).each { |i| fact << fact[-1] * i }
  digits = (1..n).to_a
  rem = k - 1
  res = +''
  n.downto(1) do |i|
    idx, rem = rem.divmod(fact[i - 1])
    res << digits.delete_at(idx).to_s
  end
  res
end
