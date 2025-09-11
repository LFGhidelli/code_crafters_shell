require_relative File.join(__dir__, 'commands/command')
require_relative File.join(__dir__, 'commands/cd')
require_relative File.join(__dir__, 'commands/echo')
require_relative File.join(__dir__, 'commands/exit')
require_relative File.join(__dir__, 'commands/external_commands')
require_relative File.join(__dir__, 'commands/pwd')
require_relative File.join(__dir__, 'commands/type')


loop do
  print '$ '
  Command.for(gets.chomp).run
end
