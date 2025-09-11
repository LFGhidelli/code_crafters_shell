require 'shellwords'
require 'readline'
# require 'byebug'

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
      ExternalCommands.new(cmd, args)
    end
  end

  attr_accessor :args

  def initialize(args)
    self.args = args
  end

  def run
  end
end
