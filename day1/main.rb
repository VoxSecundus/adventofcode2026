def day1(input)
  ids = input.split("\n").compact.map(&:to_i)

  counts = ids.tally

  mode_ids = counts.max_by(3) { |k, _| counts[k] }.map(&:first)

  mode_ids.inject(:*)
end

def day2(input)
  ids = input.split("\n").compact.map(&:to_i)

  counts = ids.tally

  mode_ids = counts.min_by(3) { |k, _| counts[k] }.map(&:first)

  mode_ids.inject(:*)

end

example_input = File.read('./example_input')
input = File.read('./input')

puts "Example: #{day1(example_input)}"
puts "Day 1: #{day1(input)}"
puts "Day 2: #{day2(input)}"

