=begin
Brute Force

def transpose(matrix)
  m = matrix.size
  n = matrix[0].size
  (0...n).map do |col|
    row = []
    m.times do |i|
      n.times do |j|
        row << matrix[i][j] if j == col
      end
    end
    row
  end
end
=end

=begin
Better Approach

def transpose(matrix)
  m = matrix.size
  n = matrix[0].size
  res = Array.new(n) { Array.new(m, 0) }
  m.times do |i|
    n.times do |j|
      res[j][i] = matrix[i][j]
    end
  end
  res
end
=end

def transpose(matrix)
  matrix.transpose
end
