class CreateAuthSessions < ActiveRecord::Migration[8.1]
  def change
    create_table :auth_sessions do |t|
      t.string :uuid
      t.datetime :expiry
      t.integer :user_id

      t.timestamps
    end
  end
end
