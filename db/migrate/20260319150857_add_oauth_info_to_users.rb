class AddOauthInfoToUsers < ActiveRecord::Migration[8.1]
  def change
    #------------------------------------------------------------------------------
    # User
    #
    # Name       SQL Type             Null    Primary Default
    # ---------- -------------------- ------- ------- ----------
    # id         INTEGER              false   true
    # name       varchar              true    false
    # usage      float                true    false
    # email      varchar              true    false
    # created_at datetime(6)          false   false
    # updated_at datetime(6)          false   false
    #
    #------------------------------------------------------------------------------
    remove_column :users, :email, :string
    add_column :users, :email_address, :string, null: false
    add_column :users, :user_id, :string, null: false
    add_column :users, :email_verified, :boolean
    add_column :users, :avatar_url, :string
    add_column :users, :locale, :string
    add_column :users, :given_name, :string
    add_column :users, :family_name, :string
  end
end
