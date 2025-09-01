# Uncomment this block to pass the first stage

# require "byebug"

BUILTINS = %w[echo exit type cmd].freeze

# commands = {
#   type: method(echo_method),

# }

def type_method(*args)
  BUILTINS.include?(args[0]) ? $stdout.write("#{args[0]} is a shell builtin") : $stdout.write("#{args[0]}: not found")
end

def echo_method(*args)
  $stdout.write(args.join(' '))
end

def exit_method(*args)
  exit 0 if command == 'exit' && args[0] == '0'
end

def file_in_path?(cmd)
  paths = ENV['PATH'].split(':')

  paths.each do |path|
    if File.file?(path) && File.executable?(path)
      "#{cmg} is #{path}"
    end
end

loop do
  $stdout.write('$ ')

  # Wait for user input
  command, *args = gets.chomp.split(' ')

  exit 0 if command == 'exit'

  if command == 'type'
    type_method(*args)
  elsif command == 'echo'
    echo_method(*args)
  else
    $stdout.write("#{command}: command not found")
  end

  puts "\n"
end
