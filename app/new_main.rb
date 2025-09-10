
require "byebug"

BUILTINS = %w[echo exit type cmd pwd cd].freeze

class Command
  def self.for(args)
    cmd, *args = args
    case cmd
    when 'echo'
      Echo.new(args)
    # TODO
    else
      UnknownCommand.new(cmd)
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
    puts self.args
  end
end

class UnknownCommand < Command
  def initialize(name)
    @name = name
  end

  def run
    puts 
  end
end


def type_command(*args)
  cmd = args[0]
  return puts("#{cmd} is a shell builtin") if BUILTINS.include?(cmd)

  path = path_to_executable(cmd)
  return puts("#{cmd} is #{path}") if path
  puts "#{cmd}: not found"
end

def echo_command(*args)
  puts args.join(' ')
end

def exit_command(*args)
  exit args.first.to_i # nil.to_i = 0
end

def path_to_executable(cmd, path_env = ENV['PATH'])
  path_env.split(':').each do |dir|
    candidate = File.join(dir, cmd)
    return candidate if File.executable?(candidate)
  end

  nil
end

def pwd_command
  puts Dir.getwd
end

def cd_command(*args)
  # debugger
end

loop do
  print '$ '
  Command.for(gets.chomp.split(' ')).run
end
