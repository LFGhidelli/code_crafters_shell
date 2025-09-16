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
        File.open(file(args, idx), 'w') do |f|
          system(@cmd, content(args, idx), out: f)
        end
      elsif idx = args.index('>>') || idx = args.index('1>>')
        File.open(file(args, idx), 'a') do |f|
          system(@cmd, content(args, idx), out: f)
        end
      elsif (idx = args.index('2>'))
        File.open(file(args, idx), 'w') do |f|
          system(@cmd, content(args, idx), err: f)
        end
      elsif (idx = args.index('2>>'))
        File.open(file(args, idx), 'a') do |f|
          system(@cmd, content(args, idx), err: f)
        end
      else
        system(@cmd, *args)
      end
    else
      puts "#{@cmd}: not found"
    end
  end

  private

  def file(args, index)
    args[index + 1]
  end

  def content(args, index)
    args[0...index]
  end
end
