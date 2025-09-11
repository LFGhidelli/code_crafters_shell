class Echo < Command
  def run
    if (idx = args.index('>>')) || (idx = args.index('1>>'))
        file = args[idx + 1]
        cmd_args = args[0...idx]
        File.open(file, 'a') do |f|
          system(@cmd, *cmd_args, out: f)
        end
    elsif (idx = args.index('>')) || (idx = args.index('1>'))
        file = args[idx + 1]
        cmd_args = args[0...idx]
        File.open(file, 'w') do |f|
          system(@cmd, *cmd_args, out: f)
        end
    elsif (idx = args.index('2>'))
        file = args[idx + 1]
        cmd_args = args[0...idx]
        File.open(file, 'w') do |f|
          system(@cmd, *cmd_args, err: f)
        end
    else
      puts args.join(' ')
    end
  end
end
