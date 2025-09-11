require_relative 'helpers/path_helper'

class ExternalCommands < Command
  include PathHelper

  def initialize(cmd, args)
    @cmd = cmd
    super(args)
  end

  def run
    if path_to_executable(@cmd)
      if (idx = args.index('>')) || (idx = args.index('1>'))
        file = args[idx + 1]
        cmd_args = args[0...idx]
        File.open(file, 'w') do |f|
          system(@cmd, *cmd_args, out: f)
        end
      elsif idx = args.index('>>') || idx = args.index('1>>')
        file = args[idx + 1]
        cmd_args = args[0...idx]
        File.open(file, 'a') do |f|
          system(@cmd, *cmd_args, out: f)
        end
      elsif (idx = args.index('2>'))
        file = args[idx + 1]
        cmd_args = args[0...idx]
        File.open(file, 'w') do |f|
          system(@cmd, *cmd_args, err: f)
        end
      elsif (idx = args.index('2>>'))
        file = args[idx + 1]
        cmd_args = args[0...idx]
        File.open(file, 'a') do |f|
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
