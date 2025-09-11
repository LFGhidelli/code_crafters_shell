require_relative '../commands/command'
require_relative '../commands/external_commands'
require_relative '../commands/cd'
require_relative '../commands/echo'
require_relative '../commands/exit'
require_relative '../commands/pwd'
require_relative '../commands/type'

loop do
  print '$ '
  Command.for(gets.chomp).run
end
