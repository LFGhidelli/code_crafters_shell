require 'readline'
# require 'byebug'

require_relative 'command'
require_relative 'external_commands'
require_relative 'cd'
require_relative 'echo'
require_relative 'exit'
require_relative 'pwd'
require_relative 'type'
require_relative 'executables_in_path'

AUTO_COMPLETE = %w[echo exit] + executables_in_path

Readline.completion_append_character = ' '
Readline.completion_proc = proc do |str|
  matches = AUTO_COMPLETE.grep(/^#{Regexp.escape(str)}/)

  if matches.empty?
    print "\a"
  end
  matches
end

loop do
  input = Readline.readline('$ ', true)
  break if input.nil?

  Command.for(input.strip).run
end
