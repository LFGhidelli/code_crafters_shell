# Uncomment this block to pass the first stage

# require "byebug"

BUILTINS = %w[echo exit type cmd].freeze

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

def file_in_path(cmd, path_env = ENV['PATH'])
  return nil if cmd.nil? || cmd.empty?

  dirs = path_env.split(':')

  dirs.each do |dir|
    next unless Dir.exist?(dir)

    candidate = File.join(dir, cmd)
    next unless File.file?(candidate)
    return candidate if File.executable?(candidate)
  end

  nil
end

loop do
  $stdout.write('$ ')
  command, *args = gets.chomp.split(' ')
  # debugger

  exit 0 if command == 'exit'

  if system(command, *args)
    break
  end

  if command == 'type'
    type_method(*args)
  elsif command == 'echo'
    echo_method(*args)
  else
    ok = system(command, *args)
    $stdout.write("#{command}: not found") if ok.nil?
  end

  puts "\n"
end
