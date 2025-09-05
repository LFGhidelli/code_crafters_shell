# require "byebug"
require 'shellwords'

BUILTINS = %w[echo exit type cmd pwd cd cat].freeze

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

# def parser(command)
#   arr_command = ""
#   arr_args    = ""
#   space_index = command.index(" ")

#   # build command until first space
#   command.chars.each do |c|
#     break if c == " "
#     arr_command += c
#   end

#   if space_index
#     remainder = command[space_index + 1..]

#     if remainder.include?("'")
#       arr_args = remainder.delete("'")
#     else
#       arr_args = remainder.split.join(" ")
#     end
#   end

#   [arr_command, arr_args]
# end

loop do
  print '$ '
  command, *args = Shellwords.split(gets.chomp)
  # command = gets.chomp
  # args = parser(command).last
  # command = parser(command).first

  exit 0 if command == 'exit'

  if command == 'type'
    type_command(args)
  elsif command == 'echo'
    echo_command(args)
  elsif file_in_path(command)
    system(command, *args)
  elsif command == 'pwd'
    pwd_command
  elsif command == 'cd'
    cd_command(args)
  else
    puts "#{command}: not found"
  end
end
