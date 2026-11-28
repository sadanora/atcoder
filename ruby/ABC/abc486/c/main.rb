n, k = gets.split.map(&:to_i)
s = gets.chomp.chars
puts n.times.count { |i| s[i] == 'o' && (i < k || s[i-k] == '.') }
