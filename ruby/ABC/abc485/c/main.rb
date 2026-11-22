n = gets.to_i
arr = gets.split.map(&:to_i).chunk_while { |a, b| a == b }.to_a
ans = arr.each_with_index.flat_map do |group, i|
  s = group.size

  if i == 0
    (1..s).reverse_each.to_a
  elsif i == arr.size - 1
    (1..s).to_a
  else
    # i + 1 : 1 2 3 4 5
    # s - i : 5 4 3 2 1
    # min   : 1 2 3 2 1
    (1..s).map { [it, s - it + 1].min }
  end
end
puts ans.join(' ')
