=begin
Brute Force

def search_matrix(matrix, target)
  matrix.any? { |row| row.include?(target) }
end
=end

=begin
Better Approach

def search_matrix(matrix, target)
  matrix.any? { |row| row.bsearch { |v| v >= target } == target }
end
=end

def search_matrix(matrix, target)
  r = 0
  c = matrix[0].size - 1
  while r < matrix.size && c >= 0
    v = matrix[r][c]
    return true if v == target
    if v > target
      c -= 1
    else
      r += 1
    end
  end
  false
end
