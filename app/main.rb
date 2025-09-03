# require "byebug"

BUILTINS = %w[echo exit type cmd].freeze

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
  puts args.join(" ")
end

def exit_method(*args)
  code = args[0] ? args[0].to_i : 0
  exit code
end

def file_in_path(cmd, path_env = ENV['PATH'])
  return nil if cmd.nil? || cmd.empty?

  dirs = path_env.split(":")

  dirs.each do |dir|
    next unless Dir.exist?(dir)

    candidate = File.join(dir, cmd)
    next unless File.file?(candidate)
    return candidate if File.executable?(candidate)
  end

  nil
end

loop do
  print "$ "
  line = gets
  break if line.nil?

  command, *args = line.chomp.split(" ")

  exit 0 if command == "exit"

  if command == "type"
    type_method(*args)
  elsif command == "echo"
    echo_method(*args)
  elsif file_in_path(command)
    system(command, *args)
  else
    puts "#{command}: not found"
  end
end
