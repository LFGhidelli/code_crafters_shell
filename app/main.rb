# Uncomment this block to pass the first stage

input = true

while input
  $stdout.write("$ ")
  
  # Wait for user input
  command, *args = gets.chomp.split(" ")
  
  $stdout.write("#{command}: command not found")
  puts ""
end
