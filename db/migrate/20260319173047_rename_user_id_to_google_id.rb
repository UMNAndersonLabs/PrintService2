class RenameUserIdToGoogleId < ActiveRecord::Migration[8.1]
  def change
    rename_column :users, :user_id, :google_id
  end
end
