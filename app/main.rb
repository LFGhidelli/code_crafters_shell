require 'readline'
# require 'byebug'

require_relative 'command'
require_relative 'external_commands'
require_relative 'cd'
require_relative 'echo'
require_relative 'exit'
require_relative 'pwd'
require_relative 'type'

def executables_in_path(path_env = ENV['PATH'])
  executables = []

  path_env.split(':').each do |dir|
    next unless Dir.exist?(dir)

    Dir.each_child(dir) do |file|
      full_path = File.join(dir, file)
      if File.file?(full_path) && File.executable?(full_path)
        executables << file
      end
    end
  end

  executables.uniq
end


AUTO_COMPLETE = %w[echo exit] + executables_in_path

Readline.completion_append_character = ' '
Readline.completion_proc = proc do |str|
  matches = AUTO_COMPLETE.grep(/^#{Regexp.escape(str)}/)

  if matches.empty? || match_executable.empty?
    print "\a"
  end
  matches
end


loop do
  input = Readline.readline('$ ', true)
  break if input.nil?

  Command.for(input.strip).run
end
