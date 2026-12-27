=begin
Brute Force

def is_valid(s)
  s = s.dup
  found = true
  while found
    found = false
    (0...s.size - 1).each do |i|
      if ["()", "[]", "{}"].include?(s[i, 2])
        s[i, 2] = ""
        found = true
        break
      end
    end
  end
  s.empty?
end
=end

=begin
Better Approach

def is_valid(s)
  stack = []
  s.each_char do |val|
    if "([{".include?(val)
      stack.push(val)
    else
      return false if stack.empty?
      return false unless ["()", "[]", "{}"].include?(stack.pop + val)
    end
  end
  stack.empty?
end
=end

def is_valid(s)
  return false if s.size.odd?
  stack = []
  s.each_char do |val|
    case val
    when "(" then stack.push(")")
    when "[" then stack.push("]")
    when "{" then stack.push("}")
    else return false if stack.empty? || stack.pop != val
    end
  end
  stack.empty?
end
