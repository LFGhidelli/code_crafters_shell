class Echo < Command
  def run
    if (idx = args.index('>>')) || (idx = args.index('1>>'))
      content = args[0...idx].join(' ')
      File.open(file(args, idx), "a") { |f| f.puts(content) }
    elsif (idx = args.index('>')) || (idx = args.index('1>'))
      content = args[0...idx].join(' ')
      File.write(file(args, idx), content + "\n")
    elsif (idx = args.index('2>'))
      puts args[0...idx].join(' ')
      File.write(file(args, idx), '')
    elsif (idx = args.index('2>>'))
      puts args[0...idx].join(' ')
    else
      puts args.join(' ')
    end
  end

  def file(args, index)
    args[index + 1]
  end

  def content(args, index)
    args[0...index].join(' ')
  end
end
