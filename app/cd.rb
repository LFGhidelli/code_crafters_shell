class Cd < Command
  def run
    if args.empty? || args.first == '~'
      Dir.chdir
    else
      begin
        Dir.chdir(args.first)
      rescue Errno::ENOENT
        puts "cd: #{args.first}: No such file or directory"
      end
    end
  end
end
