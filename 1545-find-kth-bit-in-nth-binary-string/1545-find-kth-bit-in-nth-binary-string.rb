=begin
Brute Force

def find_kth_bit(n, k)
  s = "0"
  (2..n).each do
    inv = s.reverse.tr("01", "10")
    s = s + "1" + inv
  end
  s[k - 1]
end
=end

=begin
Better Approach

def find_kth_bit(n, k)
  return "0" if n == 1
  mid = 1 << (n - 1)
  return "1" if k == mid
  return find_kth_bit(n - 1, k) if k < mid
  find_kth_bit(n - 1, 2 * mid - k) == "0" ? "1" : "0"
end
=end

def find_kth_bit(n, k)
  return ((k >> 1) & 1).to_s if k.odd?
  odd = k / (k & -k)
  (1 - ((odd >> 1) & 1)).to_s
end
