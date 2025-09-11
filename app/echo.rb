class Echo < Command
  def run
    if (idx = args.index('>>')) || (idx = args.index('1>>'))
      File.open(file(args, idx), 'a') { |f| f.puts(content(args, idx)) }
    elsif (idx = args.index('>')) || (idx = args.index('1>'))
      File.write(file(args, idx), "#{content(args, idx)}  '\n'")
    elsif (idx = args.index('2>'))
      puts content(args, idx)
      File.write(file(args, idx), '')
    elsif (idx = args.index('2>>'))
      puts content(args, idx)
    else
      puts args.join(' ')
    end
  end

  private

  def file(args, index)
    args[index + 1]
  end

  def content(args, index)
    args[0...index].join(' ')
  end
end
