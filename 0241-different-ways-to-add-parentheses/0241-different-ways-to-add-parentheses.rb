=begin
Brute Force

def diff_ways_to_compute(expression)
    res = []
    expression.each_char.with_index do |c, i|
        next unless '+-*'.include?(c)
        diff_ways_to_compute(expression[0...i]).each do |a|
            diff_ways_to_compute(expression[i + 1..]).each do |b|
                res << (c == '+' ? a + b : c == '-' ? a - b : a * b)
            end
        end
    end
    res.empty? ? [expression.to_i] : res
end
=end

=begin
Better Approach

def diff_ways_to_compute(expression, memo = {})
    return memo[expression] if memo.key?(expression)
    res = []
    expression.each_char.with_index do |c, i|
        next unless '+-*'.include?(c)
        diff_ways_to_compute(expression[0...i], memo).each do |a|
            diff_ways_to_compute(expression[i + 1..], memo).each do |b|
                res << (c == '+' ? a + b : c == '-' ? a - b : a * b)
            end
        end
    end
    memo[expression] = res.empty? ? [expression.to_i] : res
end
=end

def diff_ways_to_compute(expression)
    nums = []
    ops = []
    num = 0
    expression.each_char do |c|
        if c >= '0' && c <= '9'
            num = num * 10 + c.to_i
        else
            nums << num
            ops << c
            num = 0
        end
    end
    nums << num
    n = nums.size
    dp = Array.new(n) { Array.new(n) { [] } }
    n.times { |i| dp[i][i] = [nums[i]] }
    (2..n).each do |len|
        (0..n - len).each do |i|
            j = i + len - 1
            (i...j).each do |k|
                op = ops[k]
                dp[i][k].each do |a|
                    dp[k + 1][j].each do |b|
                        dp[i][j] << (op == '+' ? a + b : op == '-' ? a - b : a * b)
                    end
                end
            end
        end
    end
    dp[0][n - 1]
end
