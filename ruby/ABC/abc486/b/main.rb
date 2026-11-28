n, m = gets.split.map(&:to_i)
as = gets.split.map(&:to_i)
arr = m.times.map { gets.split.map(&:to_i) }
arr.each do |x, y|
  as.delete(x)
  as.push(y)
end
puts as.sort.join(' ')
