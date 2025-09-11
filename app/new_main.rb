require 'byebug'
require 'shellwords'

BUILTINS = %w[echo exit type cmd pwd cd].freeze

class Command
  def self.for(args)
    cmd, *args = Shellwords.split(args)

    case cmd
    when 'echo'
      Echo.new(args)
    when 'exit'
      Exit.new(args)
    when 'pwd'
      Pwd.new(args)
    when 'cd'
      Cd.new(args)
    when 'type'
      Type.new(args)
    else
      ExternalCommand.new(cmd, args)
    end
  end

  attr_accessor :args

  def initialize(args)
    self.args = args
  end

  def run
  end
end

class Echo < Command
  def run
    if (idx = args.index('>')) || (idx = args.index('1>'))
      file = args[idx + 1]
      content = args[0...idx].join(' ')
      File.write(file, content + "\n")
    elsif (idx = args.index('2>'))
      file = args[idx + 1]
      puts args[0...idx].join(' ')
      File.write(file, '')
    else
      puts args.join(' ')
    end
  end
end

class Pwd < Command
  def run
    puts Dir.getwd
  end
end

class Cd < Command
  def run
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
end

class Exit < Command
  def run
    exit args.first.to_i
  end
end

class Type < Command
  def run
    cmd = args.first
    return puts("#{cmd} is a shell builtin") if BUILTINS.include?(cmd)

    path = path_to_executable(cmd)
    return puts("#{cmd} is #{path}") if path

    puts "#{cmd}: not found"
  end
end

class ExternalCommand < Command
  def initialize(cmd, args)
    @cmd = cmd
    super(args)
  end

  def run
    if path_to_executable(@cmd)
      if (idx = args.index('>')) || (idx = args.index('1>'))
        file = args[idx + 1]
        cmd_args = args[0...idx]
        File.open(file, "w") do |f|
          system(@cmd, *cmd_args, out: f)
        end
      elsif (idx = args.index('2>'))
        file = args[idx + 1]
        cmd_args = args[0...idx]
        File.open(file, "w") do |f|
          system(@cmd, *cmd_args, err: f)
        end
      else
        system(@cmd, *args)
      end
    else
      puts "#{@cmd}: not found"
    end
  end
end

def path_to_executable(cmd, path_env = ENV['PATH'])
  path_env.split(':').each do |dir|
    candidate = File.join(dir, cmd)
    return candidate if File.executable?(candidate)
  end

  nil
end

loop do
  print '$ '
  Command.for(gets.chomp).run
end
