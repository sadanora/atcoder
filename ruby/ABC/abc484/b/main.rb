n = gets.to_i
as = gets.split.map(&:to_i)
if !as.include?(9)
  puts -1
else
  puts as.min
end
