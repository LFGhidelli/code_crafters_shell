# Uncomment this block to pass the first stage

# require "byebug"

BUILTINS = ['echo', 'exit', 'type']

loop do
  $stdout.write('$ ')

  # Wait for user input
  command, *args = gets.chomp.split(' ')

  exit 0 if command == 'exit' && args[0] == '0'

  if command == 'type'
    BUILTINS.include?(args[0]) ? $stdout.write("#{args[0]} is a shell builtin") : $stdout.write("#{args[0]}: command not found")
  elsif command == 'echo'
    $stdout.write(args.join(' '))
  else
    $stdout.write("#{command}: command not found")
  end
  puts "\n"
end
