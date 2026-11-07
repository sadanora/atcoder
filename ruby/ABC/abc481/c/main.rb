q = gets.to_i
hash = {}
id = 1
q.times do
  name = gets.chomp
  if hash.key?(name)
    puts hash[name]
  else
    hash[name] = id
    puts id
    id += 1
  end
end
