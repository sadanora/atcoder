n, m = gets.split.map(&:to_i)
arr = n.times.map { gets.chomp.chars }
arr.each_with_index do |fau, i|
  if fau.all?('x')
    puts "Faucet #{i+1}"
    exit
  end 
end
arr.transpose.each_with_index do |fau, i|
  if fau.all?('x')
    puts "Drain #{i+1}"
    exit
  end 
end
