# Uncomment this block to pass the first stage

require "byebug"

BUILTINS = %w[echo exit type cmd].freeze

# commands = {
#   type: method(echo_method),

# }

def type_method(*args)
  if BUILTINS.include?(args[0])
    $stdout.write("#{args[0]} is a shell builtin")
  elsif (path = file_in_path(args))
    $stdout.write("#{args[0]} is #{path}")
  else
    $stdout.write("#{args[0]}: not found")
  end
end

def echo_method(*args)
  $stdout.write(args.join(' '))
end

def exit_method(*args)
  exit 0 if command == 'exit' && args[0] == '0'
end

def file_in_path(cmd, path_env = ENV["PATH"])
  return nil if cmd.nil? || cmd.empty?

  dirs = (path_env || "")
          .split(File::PATH_SEPARATOR)      # ":" on Unix
          .map { |d| d.empty? ? "." : d }   # empty means current dir

  dirs.each do |dir|
    next unless Dir.exist?(dir)              # PATH can include missing dirs
    candidate = File.join(dir, cmd)
    next unless File.file?(candidate)        # skip dirs
    return candidate if File.executable?(candidate)
  end

  nil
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
