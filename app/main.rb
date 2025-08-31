# Uncomment this block to pass the first stage

loop do
  $stdout.write("$ ")

  # Wait for user input
  command, *args = gets.chomp.split(" ")

  $stdout.write("#{command}: command not found")
  puts "\n"

  $stdout.write('$ exit')
  puts "\n"
  command, *args = gets.chomp.split(" ")
  break if command = 0
end

