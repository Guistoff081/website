require "io/console"

namespace :portfolio do
  desc "Create or rotate an administrator in an interactive terminal"
  task admin: :environment do
    abort "Run this task in an interactive terminal." unless $stdin.tty?

    print "Administrator email: "
    email = $stdin.gets&.strip
    abort "Enter a valid email address." unless email&.match?(URI::MailTo::EMAIL_REGEXP)

    password = $stdin.getpass("New password: ")
    confirmation = $stdin.getpass("Confirm password: ")
    abort "Use 16 to 72 bytes for the password." unless password.bytesize.between?(16, 72)
    abort "Passwords did not match." unless password == confirmation

    User.transaction do
      user = User.find_or_initialize_by(email_address: email)
      user.update!(password: password, password_confirmation: confirmation)
      user.sessions.delete_all
    end
    puts "Administrator password saved. Existing sessions were revoked."
  end
end
