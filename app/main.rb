require_relative '../app/commands/command'
require_relative '../app/commands/external_commands'
require_relative '../app/commands/cd'
require_relative '../app/commands/echo'
require_relative '../app/commands/exit'
require_relative '../app/commands/pwd'
require_relative '../app/commands/type'

loop do
  print '$ '
  Command.for(gets.chomp).run
end
