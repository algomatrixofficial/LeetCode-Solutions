=begin
Brute Force

def max_score(events, transition_cost, decay)
  n = events.size
  go = lambda do |i, s, run|
    return 0 if i == n
    (0...3).map do |c|
      pen = c == s ? decay[c] * run : transition_cost[s][c]
      events[i][c] - pen + go.call(i + 1, c, c == s ? run + 1 : 1)
    end.max
  end
  (0...3).map { |s| events[0][s] + go.call(1, s, 1) }.max
end
=end

def max_score(events, transition_cost, decay)
  n = events.size
  best = Array.new(3) { Array.new(n + 2, 0) }
  3.times { |s| best[s][1] = events[0][s] }
  (1...n).each do |i|
    mx = (0...3).map { |p| best[p][1..i].max }
    3.times do |s|
      row = best[s]
      d = decay[s]
      e = events[i][s]
      i.downto(1) { |k| row[k + 1] = row[k] - d * k + e }
      row[1] = (0...3).reject { |p| p == s }.map { |p| mx[p] - transition_cost[p][s] }.max + e
    end
  end
  (0...3).map { |s| best[s][1..n].max }.max
end
