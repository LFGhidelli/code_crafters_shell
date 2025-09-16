module FileSanitizer
  def file(args, index)
    args[index + 1]
  end

  def content(args, index)
    args[0...index].join(' ')
  end
end
