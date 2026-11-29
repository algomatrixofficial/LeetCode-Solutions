=begin
Brute Force

def is_match(s, p)
    match = lambda do |i, j|
        return i == s.size if j == p.size
        first = i < s.size && (p[j] == s[i] || p[j] == '.')
        if j + 1 < p.size && p[j + 1] == '*'
            match.call(i, j + 2) || (first && match.call(i + 1, j))
        else
            first && match.call(i + 1, j + 1)
        end
    end
    match.call(0, 0)
end
=end

=begin
Better Approach

def is_match(s, p)
    memo = {}
    match = lambda do |i, j|
        return memo[[i, j]] if memo.key?([i, j])
        ans = if j == p.size
            i == s.size
        else
            first = i < s.size && (p[j] == s[i] || p[j] == '.')
            if j + 1 < p.size && p[j + 1] == '*'
                match.call(i, j + 2) || (first && match.call(i + 1, j))
            else
                first && match.call(i + 1, j + 1)
            end
        end
        memo[[i, j]] = ans
    end
    match.call(0, 0)
end
=end

def is_match(s, p)
    m, n = s.size, p.size
    dp = Array.new(m + 1) { Array.new(n + 2, false) }
    dp[m][n] = true
    m.downto(0) do |i|
        (n - 1).downto(0) do |j|
            first = i < m && (p[j] == s[i] || p[j] == '.')
            if j + 1 < n && p[j + 1] == '*'
                dp[i][j] = dp[i][j + 2] || (first && dp[i + 1][j])
            else
                dp[i][j] = first && dp[i + 1][j + 1]
            end
        end
    end
    dp[0][0]
end
