n = gets.to_i
s = gets.chomp.chars
l = %w[A B C].map { s.index(it) || n }.max
r = %w[A B C].map { s.rindex(it) || -1 }.min
if l > r
  puts 0
  exit
end
counts = Hash.new(0)
i = l + 1
ans = 0
(l+1...r).each do |j|
  counts[s[j]] += 1
  while %w[A B C].all? { counts[it] > 0 }
    counts[s[i]] -= 1
    i += 1
  end
  ans += i - l - 1
end
puts ans
