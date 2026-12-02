def day1(input)
  path = [:r, :o, :y, :g, :b, :v]
  current_position = :r
  total_distance_travelled = 0
  route = input.chomp.split('')

  route.each do |n|
    target = n.to_sym

    current_idx = path.find_index(current_position)
    target_idx = path.find_index(target)

    distance_travelled = ((target_idx - current_idx - 1) % 6) + 1

    total_distance_travelled += distance_travelled
    current_position = path[(path.find_index(current_position) + distance_travelled) % 6]
  end

  total_distance_travelled
end

def day2(input)
  path = [:r, :o, :y, :g, :b, :v]
  current_position = :r
  total_distance_travelled = 0
  route = input.chomp.split('')

  sorted_route = ''
  rs = 0

  route.each_with_index do |x, idx|
    if x == 'r'
      rs += 1
      route.delete_at(idx)
    end
  end

  rs.times { sorted_route += 'r' }
  sorted_route << route.sort_by { |i| path.find_index(i.to_sym) }.join('').reverse

  sorted_route.split('').each do |n|
    target = n.to_sym

    current_idx = path.find_index(current_position)
    target_idx = path.find_index(target)

    distance_travelled = ((target_idx - current_idx - 1) % 6) + 1

    total_distance_travelled += distance_travelled
    current_position = path[(path.find_index(current_position) + distance_travelled) % 6]
  end

  total_distance_travelled
end

example_input = File.read('./example_input')
input = File.read('./input')

puts "Example: #{day2(example_input)}"
puts "Day 1: #{day1(input)}"
puts "Day 2: #{day2(input)}"
