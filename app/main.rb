# Uncomment this block to pass the first stage

# require "byebug"

loop do
  $stdout.write("$ ")

  # Wait for user input
  command, *args = gets.chomp.split(" ")

  exit 0 if command == 'exit' && args[0] == '0'

  if command == 'echo'
    $stdout.write(args.join(' '))
  else
    $stdout.write("#{command}: command not found")
  end
  puts "\n"
end
