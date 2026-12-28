=begin
Brute Force

def maximal_rectangle(matrix)
  m = matrix.size
  n = matrix[0].size
  best = 0
  (0...m).each do |r1|
    (0...n).each do |c1|
      (r1...m).each do |r2|
        (c1...n).each do |c2|
          ok = (r1..r2).all? { |r| (c1..c2).all? { |c| matrix[r][c] == "1" } }
          best = [best, (r2 - r1 + 1) * (c2 - c1 + 1)].max if ok
        end
      end
    end
  end
  best
end
=end

=begin
Better Approach

def maximal_rectangle(matrix)
  m = matrix.size
  n = matrix[0].size
  width = Array.new(m) { Array.new(n, 0) }
  (0...m).each do |r|
    (0...n).each do |c|
      width[r][c] = (c > 0 ? width[r][c - 1] : 0) + 1 if matrix[r][c] == "1"
    end
  end
  best = 0
  (0...m).each do |r|
    (0...n).each do |c|
      w = Float::INFINITY
      k = r
      while k >= 0 && width[k][c] > 0
        w = [w, width[k][c]].min
        best = [best, w * (r - k + 1)].max
        k -= 1
      end
    end
  end
  best
end
=end

def maximal_rectangle(matrix)
  n = matrix[0].size
  h = Array.new(n + 1, 0)
  best = 0
  matrix.each do |row|
    (0...n).each { |c| h[c] = row[c] == "1" ? h[c] + 1 : 0 }
    st = []
    (0..n).each do |i|
      while !st.empty? && h[st[-1]] >= h[i]
        height = h[st.pop]
        left = st.empty? ? -1 : st[-1]
        best = [best, height * (i - left - 1)].max
      end
      st << i
    end
  end
  best
end
