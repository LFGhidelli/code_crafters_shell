require_relative 'helpers/path_helper'

BUILTINS = %w[echo exit type cmd pwd cd].freeze

class Type < Command
  include PathHelper

  def run
    cmd = args.first
    return puts("#{cmd} is a shell builtin") if BUILTINS.include?(cmd)

    path = path_to_executable(cmd)
    return puts("#{cmd} is #{path}") if path

    puts "#{cmd}: not found"
  end
end
