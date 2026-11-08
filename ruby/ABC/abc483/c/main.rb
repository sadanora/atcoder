n, m = gets.split.map(&:to_i)
arr = m.times.map { gets.split.map { it.to_i - 1 } }

cands = Array.new(n, 0)
seconds = Array.new(n) { [] }

arr.each do |a, b|
  cands[a] += 1
  seconds[a] << b
end

ordered = (0...n).sort_by { |i| [-cands[i], i] }

n.times do |i|
  winner = ordered[i == ordered[0] ? 1 : 0]
  max = cands[winner]

  seconds[i].tally.each do |t, count|
    res = cands[t] + count

    if res > max || (res == max && t < winner)
      winner, max = t, res
    end
  end

  puts winner + 1
end
