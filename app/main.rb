# require "byebug"

BUILTINS = %w[echo exit type cmd pwd].freeze

def type_method(*args)
  cmd = args[0]
  if BUILTINS.include?(cmd)
    puts "#{cmd} is a shell builtin"
  elsif (path = file_in_path(cmd))
    puts "#{cmd} is #{path}"
  else
    puts "#{cmd}: not found"
  end
end

def echo_method(*args)
  puts args.join(' ')
end

def exit_method(*args)
  code = args[0] ? args[0].to_i : 0
  exit code
end

def file_in_path(cmd, path_env = ENV['PATH'])
  path_env.split(':').each do |dir|
    candidate = File.join(dir, cmd)
    return candidate if Dir.exist?(dir) && File.file?(candidate) && File.executable?(candidate)
  end

  nil
end

def pwd_method
  puts Dir.getwd
end

loop do
  print '$ '
  command, *args = gets.chomp.split(' ')

  exit 0 if command == 'exit'

  if command == 'type'
    type_method(*args)
  elsif command == 'echo'
    echo_method(*args)
  elsif file_in_path(command)
    system(command, *args)
  elsif command == 'pwd'
    pwd_method
  else
    puts "#{command}: not found"
  end
end
