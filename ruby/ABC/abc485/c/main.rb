n = gets.to_i
arr = gets.split.map(&:to_i).chunk_while { |a, b| a == b }.to_a
ans = []
ans << (1..(arr[0].size)).reverse_each.to_a
if n >= 3
  arr[1..(arr.size-2)].each do |x|
    size = x.size
    if size.odd?
      m = size / 2 + 1
      l = (1..m).to_a
      r = (1...m).reverse_each.to_a
    else
      m = size / 2
      l = (1..m).to_a
      r = (1..m).reverse_each.to_a
    end
    ans << [l, r]
  end
end
ans << (1..(arr[-1].size)).to_a
puts ans.flatten.join(' ')
