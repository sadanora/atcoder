def bfs(start, n, tos)
  cnt = 1
  visited = Array.new(n+1, false)
  visited[start] = true
  queue = [start]
  while !queue.empty?
    now = queue.shift
    tos[now].each do |to|
      next if visited[to]

      cnt += 1
      visited[to] = true
      queue << to
    end
  end
  cnt
end

n, m = gets.split.map(&:to_i)
tos = Array.new(n+1) { [] }
m.times do
  a, b = gets.split.map(&:to_i)
  tos[a] << b
end
puts (1..n).sum { |i| bfs(i, n, tos) }
