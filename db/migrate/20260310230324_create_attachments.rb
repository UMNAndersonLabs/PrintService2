class CreateAttachments < ActiveRecord::Migration[8.1]
  def change
    create_table :attachments do |t|
      t.timestamps
    end
    add_column :attachments, :uuid, :string, null: true
    remove_column :orders, :models
    add_belongs_to :orders, :attachment, foreign_key: true
  end
end
