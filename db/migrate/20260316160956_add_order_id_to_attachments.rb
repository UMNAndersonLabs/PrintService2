class AddOrderIdToAttachments < ActiveRecord::Migration[8.1]
  def change
    add_foreign_key :orders, :attachments
  end
end
