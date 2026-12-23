=begin
Brute Force

def all_possible_fbt(n)
  return [] if n.even?
  return [TreeNode.new(0)] if n == 1
  res = []
  (1...n).step(2) do |left|
    all_possible_fbt(left).each do |l|
      all_possible_fbt(n - 1 - left).each do |r|
        res << TreeNode.new(0, l, r)
      end
    end
  end
  res
end
=end

=begin
Better Approach

def all_possible_fbt(n)
  memo = {}
  build = lambda do |k|
    return [] if k.even?
    return [TreeNode.new(0)] if k == 1
    memo[k] ||= (1...k).step(2).flat_map do |left|
      build.call(left).product(build.call(k - 1 - left)).map { |l, r| TreeNode.new(0, l, r) }
    end
  end
  build.call(n)
end
=end

def all_possible_fbt(n)
  return [] if n.even?
  dp = Array.new(n + 1) { [] }
  dp[1] = [TreeNode.new(0)]
  (3..n).step(2) do |size|
    (1...size).step(2) do |left|
      dp[left].each do |l|
        dp[size - 1 - left].each do |r|
          dp[size] << TreeNode.new(0, l, r)
        end
      end
    end
  end
  dp[n]
end
