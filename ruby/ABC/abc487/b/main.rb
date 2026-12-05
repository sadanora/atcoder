a, b = gets.split.map(&:to_f)
if a*2 <= b
  puts -1
  exit
end
arr = [a]
i = 0
while arr.sum < b
  arr << arr[i]/2.0
  i += 1
end
puts i+1
