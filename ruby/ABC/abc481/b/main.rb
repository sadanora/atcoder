n, k = gets.split.map(&:to_i)
as = gets.split.map(&:to_i)
ans = 0
ans += 1 if as[0] == k
(1..(n-1)).each do |i|
  pre = as[i-1]
  cur = as[i]
  next if pre == k

  if pre > k
    ans += 1 if cur <= k
  elsif pre < k
    ans += 1 if cur >= k
  end
end
puts ans
