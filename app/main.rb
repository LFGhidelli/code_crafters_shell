require 'readline'
# require 'byebug'

require_relative 'command'
require_relative 'external_commands'
require_relative 'cd'
require_relative 'echo'
require_relative 'exit'
require_relative 'pwd'
require_relative 'type'
require_relative './helpers/read_line'

loop do
  input = Readline.readline("$ ", true)
  break if input.nil?

  Command.for(input.strip).run
end
