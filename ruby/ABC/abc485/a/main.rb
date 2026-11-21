a, b = gets.split.map(&:to_i)
puts (a > 0 && b > 0) || (a < 0 && b < 0) ? "Yes" : "No"
