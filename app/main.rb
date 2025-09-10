# require "byebug"

require 'shellwords'

BUILTINS = %w[echo exit type cmd pwd cd].freeze

def type_command(args)
  cmd = args.first
  if BUILTINS.include?(cmd)
    puts "#{cmd} is a shell builtin"
  elsif (path = file_in_path(cmd))
    puts "#{cmd} is #{path}"
  else
    puts "#{cmd}: not found"
  end
end

def echo_command(args)
  puts args.join(' ')
end

def exit_command(args)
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

def cd_command(args)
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
  if (idx = args.index('>')) || (idx = args.index('1>') || idx = args.index('2>'))
    file_name = args[idx + 1]
    args = args[0...idx]
  end
  [args, file_name]
end

def redirecting_command(file_name, args)
  File.write(file_name, args.join + "\n")
end

def double_parser(args)
  if (idx = args.index('2>'))
    file_name = args[idx + 1]
    args = args[0...idx]
  end

  [args, file_name]
end

loop do
  print '$ '
  command, *args = Shellwords.split(gets.chomp)
  
  exit 0 if command == 'exit'
  
  if command == 'type'
    type_command(args)
  elsif command == 'echo'
    cmd_args, file_name = *parser(args)
    if file_name
      redirecting_command(file_name, cmd_args)
    else
      echo_command(cmd_args)
    end
  elsif file_in_path(command)
    if args.include?('2>')
      cmd_args, file_name = double_parser(args)
      # debugger
      system(command, *cmd_args, err: file_name)
    elsif args.include?('>') || args.include?('1>')
      cmd_args, file_name = double_parser(args)
      system(command, *cmd_args, out: file_name)
    else
      system(command, *args)
    end
  elsif command == 'pwd'
    pwd_command
  elsif command == 'cd'
    cd_command(cmd_args)
  else
    puts "#{command}: not found"
  end
end

