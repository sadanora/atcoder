n, m = gets.split.map(&:to_i)
arr = n.times.map { gets.chomp.chars }
arr.each_with_index do |f, i|
  if f.all?('x')
    puts "Faucet #{i+1}"
    exit
  end 
end
arr.transpose.each_with_index do |d, i|
  if d.all?('x')
    puts "Drain #{i+1}"
    exit
  end 
end
