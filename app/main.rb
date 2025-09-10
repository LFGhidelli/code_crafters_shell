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
  puts args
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
  stdout_file = nil
  stderr_file = nil

  if (idx = args.index('>')) || (idx = args.index('1>'))
    stdout_file = args[idx + 1]
    args = args[0...idx]
  end

  if (idx = args.index('2>'))
    stderr_file = args[idx + 1]
    args = args[0...idx]
  end

  [args, stdout_file, stderr_file]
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

  cmd_args, stdout_file, stderr_file = parser(args)

  if command == 'type'
    type_command(cmd_args)

  elsif command == 'echo'
    output = cmd_args.join(" ")
    if stdout_file
      File.write(stdout_file, output + "\n")
    else
      puts output
    end
    # ✅ always create stderr file if requested
    File.write(stderr_file, "") if stderr_file

  elsif file_in_path(command)
    out_file = stdout_file ? File.open(stdout_file, "w") : $stdout
    err_file = stderr_file ? File.open(stderr_file, "w") : $stderr
    system(command, *cmd_args, out: out_file, err: err_file)
    out_file.close if stdout_file
    err_file.close if stderr_file

  elsif command == 'pwd'
    pwd_command

  elsif command == 'cd'
    cd_command(cmd_args)

  else
    puts "#{command}: not found"
  end
end
