class Echo < Command
  def run
    # debugger
    if (idx = args.index('>>')) || (idx = args.index('1>>'))
      file = args[idx + 1]
      content = args[0...idx].join(' ')
      File.open(file, "a") { |f| f.puts(content) }
    elsif (idx = args.index('>')) || (idx = args.index('1>'))
      file = args[idx + 1]
      content = args[0...idx].join(' ')
      File.write(file, content + "\n")
    elsif (idx = args.index('2>'))
      file = args[idx + 1]
      puts args[0...idx].join(' ')
      File.write(file, '')
    elsif (idx = args.index('2>>'))
      file = args[idx + 1]
      content = args[0...idx].join(' ')
      puts content
      # File.open(file, "a") { |f| f.puts(content) }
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
