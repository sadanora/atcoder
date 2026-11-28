n = gets.to_i
s = gets.chomp.chars
ans = s.map do |t|
        if t == 'A'
          'Alpha'
        elsif t == 'B'
          'Bravo'
        else
          'Charlie'
        end
      end
puts ans.join(' ')
