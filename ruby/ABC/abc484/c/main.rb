n = gets.to_i
as = gets.split.map(&:to_i)
bs = gets.split.map(&:to_i)
if as.sort != bs.sort
  puts "No"
  exit
end

l = 0
n.times do
  break if as[l] != bs[l]
  l += 1
end
r = n-1
(n-1).downto(0) do
  break if as[r] != bs[r]
  r -= 1
end

res = "No"
if [l, r] == [n, -1] || as[l..r] == [bs[r], *bs[l..r-1]] || as[l..r] == [*bs[l+1..r], bs[l]]
  res = "Yes"
end
puts res
