module PathHelper
  def path_to_executable(cmd, path_env = ENV['PATH'])
    path_env.split(':').each do |dir|
      candidate = File.join(dir, cmd)
      return candidate if File.executable?(candidate)
    end

    nil
  end
end
