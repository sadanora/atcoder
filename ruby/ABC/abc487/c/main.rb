n = gets.to_i
arr = n.times.map { gets.split.map(&:to_i) }
INF = Float::INFINITY
dist = Array.new(n) { Array.new(n, INF) }
dist[0][0] = 1
queue = [[0,0]]
di = [-1, 0, 1, 0]
dj = [0, -1, 0, 1]

until queue.empty?
  i, j = queue.shift
  x = arr[i][j]

  4.times do |v|
    ni = i+di[v]
    nj = j+dj[v]
    next if ni < 0 || nj < 0 || ni >= n || nj >= n
    next if dist[ni][nj] != INF

    nx = arr[ni][nj]
    if (i+j).even?
      next if x <= nx
    else
      next if x >= nx
    end
    dist[ni][nj] = dist[i][j]+1
    queue << [ni, nj]
  end
end
ans = dist[n-1][n-1]
ans = -1 if ans == INF
puts ans

__END__
visited = Array.new(n) { Array.new(n, false) }
p visited
tos = Array.new(n) { Array.new(n) { [] } }
n.times do
  i, j = gets.split.map(&:to_i)
  tos[i-1] << j-1
end
p tos
ds = [[-1, 0], [0, -1], [1, 0], [0, 1]]
ans = 0
queue = [[0,0]]
# while !queue.size.zero?
#   i, j = q.shift
#   unless visited[i][j]
#     visited[i][j] = true





__END__


n.times do |i|
  n.times do |j|
    next if visited[i][j]

    is_enclosed = true
    stack = [[i, j]]
    visited[i][j] = true

    while !stack.empty?
      curr_i, curr_j = stack.pop
      if curr_i == 0 || curr_i == n-1 || curr_j == 0 || curr_j == n-1
        is_enclosed = false
      end
      ds.each do |di, dj|
        ni, nj = curr_i + di, curr_j + dj

        if ni >= 0 && ni < n && nj >= 0 && nj < n && arr[ni][nj] == '.' && !visited[ni][nj]
          visited[ni][nj] = true
          stack.push([ni, nj])
        end
      end

    while !stack.empty?
      curr_i, curr_j = stack.pop
      if curr_i == 0 || curr_i == h-1 || curr_j == 0 || curr_j == w-1
        is_enclosed = false
      end

      ds.each do |di, dj|
        ni, nj = curr_i + di, curr_j + dj

        if ni >= 0 && ni < h && nj >= 0 && nj < w && arr[ni][nj] == '.' && !visited[ni][nj]
          visited[ni][nj] = true
          stack.push([ni, nj])
        end
      end
    end
    ans += 1 if is_enclosed
  end
end
puts ans

__END__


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
n = gets.to_i
arr = n.times.map { gets.split.map(&:to_i) }

# n, m = gets.split.map(&:to_i)
# tos = Array.new(n+1) { [] }
# m.times do
#   a, b = gets.split.map(&:to_i)
#   tos[a] << b
# end
# puts (1..n).sum { |i| bfs(i, n, tos) }
