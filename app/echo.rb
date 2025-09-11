class Echo < Command
  def run
    if (idx = args.index('>>')) || (idx = args.index('1>>'))
      file = args[idx + 1]
      content = args[0...idx].join(' ')
      File.open(file, "a") { |f| f.puts(content) }   # append mode
    elsif (idx = args.index('>')) || (idx = args.index('1>'))
      file = args[idx + 1]
      content = args[0...idx].join(' ')
      File.write(file, content + "\n")               # overwrite mode
    elsif (idx = args.index('2>'))
      file = args[idx + 1]
      puts args[0...idx].join(' ')
      File.write(file, '')                           # just creates/truncates
    else
      puts args.join(' ')
    end
  end
end
