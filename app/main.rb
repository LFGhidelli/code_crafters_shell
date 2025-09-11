require_relative File.join(__dir__, 'commands/command.rb')
require_relative File.join(__dir__, 'commands/cd.rb')
require_relative File.join(__dir__, 'commands/echo.rb')
require_relative File.join(__dir__, 'commands/exit.rb')
require_relative File.join(__dir__, 'commands/external_commands.rb')
require_relative File.join(__dir__, 'commands/pwd.rb')
require_relative File.join(__dir__, 'commands/type.rb')


loop do
  print '$ '
  Command.for(gets.chomp).run
end
