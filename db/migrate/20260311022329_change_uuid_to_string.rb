class ChangeUuidToString < ActiveRecord::Migration[8.1]
  def change
    change_column :attachments, :uuid, :string, null: false
  end
end
