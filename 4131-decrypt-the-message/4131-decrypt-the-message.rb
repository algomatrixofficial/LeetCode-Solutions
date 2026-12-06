=begin
Brute Force

def decrypt_message(s)
  s.split(' ').map do |token|
    letters, key = token.split('#')
    key = key.to_i % 26
    letters.chars.map do |c|
      key.times { c = c == 'a' ? 'z' : (c.ord - 1).chr }
      c
    end.join
  end.join(' ')
end
=end

=begin
Better Approach

def decrypt_message(s)
  s.split(' ').map do |token|
    letters, key = token.split('#')
    shift = key.to_i % 26
    letters.bytes.map { |c| (97 + (c - 97 - shift) % 26).chr }.join
  end.join(' ')
end
=end

def decrypt_message(s)
  b = s.bytes
  n = b.size
  out = []
  i = 0
  while i < n
    start = i
    i += 1 while b[i] != 35
    finish = i
    i += 1
    shift = 0
    while i < n && b[i] != 32
      shift = (shift * 10 + b[i] - 48) % 26
      i += 1
    end
    out << 32 unless out.empty?
    (start...finish).each { |j| out << 97 + (b[j] - 97 - shift) % 26 }
    i += 1
  end
  out.pack('C*')
end
