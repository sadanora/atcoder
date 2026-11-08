n, q = gets.split.map(&:to_i)
ks = gets.split.map(&:to_i)
cards = (1..n).to_a
ks.each do |k|
  target = cards[0..k-1].map { -it }
  if k < n
    rest = cards[k..]
  else
    rest = []
  end
  cards = [*cards[0..k-1].map { -it }.reverse, *rest]
end
puts cards
