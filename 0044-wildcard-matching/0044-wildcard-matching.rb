=begin
Brute Force

def is_match(s, p)
    go = lambda do |i, j|
        return i == s.size if j == p.size
        if p[j] == '*'
            go.call(i, j + 1) || (i < s.size && go.call(i + 1, j))
        else
            i < s.size && (p[j] == '?' || p[j] == s[i]) && go.call(i + 1, j + 1)
        end
    end
    go.call(0, 0)
end
=end

=begin
Better Approach

def is_match(s, p)
    m, n = s.size, p.size
    dp = Array.new(m + 1) { Array.new(n + 1, false) }
    dp[0][0] = true
    (1..n).each { |j| dp[0][j] = dp[0][j - 1] && p[j - 1] == '*' }
    (1..m).each do |i|
        (1..n).each do |j|
            if p[j - 1] == '*'
                dp[i][j] = dp[i][j - 1] || dp[i - 1][j]
            else
                dp[i][j] = dp[i - 1][j - 1] && (p[j - 1] == '?' || p[j - 1] == s[i - 1])
            end
        end
    end
    dp[m][n]
end
=end

def is_match(s, p)
    i = j = mark = 0
    star = -1
    while i < s.size
        if j < p.size && (p[j] == '?' || p[j] == s[i])
            i += 1
            j += 1
        elsif j < p.size && p[j] == '*'
            star = j
            j += 1
            mark = i
        elsif star != -1
            j = star + 1
            mark += 1
            i = mark
        else
            return false
        end
    end
    j += 1 while j < p.size && p[j] == '*'
    j == p.size
end
