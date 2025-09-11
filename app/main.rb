require_relative 'command'
require_relative 'external_commands'
require_relative 'cd'
require_relative 'echo'
require_relative 'exit'
require_relative 'pwd'
require_relative 'type'

loop do
  print '$ '
  Command.for(gets.chomp).run
end
