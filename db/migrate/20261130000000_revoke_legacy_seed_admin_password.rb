class RevokeLegacySeedAdminPassword < ActiveRecord::Migration[8.1]
  class LegacyUser < ActiveRecord::Base
    self.table_name = "users"
  end

  class LegacySession < ActiveRecord::Base
    self.table_name = "sessions"
  end

  def up
    user = LegacyUser.find_by(email_address: "admin@guistoff.dev")
    return unless user && BCrypt::Password.new(user.password_digest).is_password?("changeme123")

    user.update!(password_digest: BCrypt::Password.create(SecureRandom.hex(32)))
    LegacySession.where(user_id: user.id).delete_all
  end

  def down
    raise ActiveRecord::IrreversibleMigration, "The retired seed password must stay revoked"
  end
end
