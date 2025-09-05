# require "byebug"

BUILTINS = %w[echo exit type cmd pwd cd].freeze

def type_command(*args)
  cmd = args[0]
  if BUILTINS.include?(cmd)
    puts "#{cmd} is a shell builtin"
  elsif (path = file_in_path(cmd))
    puts "#{cmd} is #{path}"
  else
    puts "#{cmd}: not found"
  end
end

def echo_command(command, args)
  if args.include?("'")
    puts parser(args)
  else
    puts args.join(" ")
  end
end

def exit_command(*args)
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

def pwd_command
  puts Dir.getwd
end

def cd_command(*args)
  if args.empty? || args.first == '~'
    Dir.chdir
  else
    begin
      Dir.chdir(args.first)
    rescue Errno::ENOENT
      puts "cd: #{args.first}: No such file or directory"
    end
  end
end

def parser(args)
  # space_index = command.index(" ")
  # command_str = command[0...space_index]

  # args = command[space_index + 1...]

  args_no_quotes = ''

  args.chars.each do |c|
    if c != "'"
      args_no_quotes += c
    end
  end

  args_no_quotes
end

loop do
  print '$ '
  # command, *args = gets.chomp.split(' ')

  command = gets.chomp

  if command.include?("'")
    space_index = command.index(" ")
    args = command[space_index + 1..]
    command = command[0...space_index]
  else
    command, *args = command.split(' ')
  end

  exit 0 if command == 'exit'

  if command == 'type'
    type_command(*args)
  elsif command == 'echo'
    echo_command(command, args)
  elsif file_in_path(command)
    system(command, *args)
  elsif command == 'pwd'
    pwd_command
  elsif command == 'cd'
    cd_command(*args)
  else
    puts "#{command}: not found"
  end
end
