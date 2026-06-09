class AddOrderIdToAttachmentsRetry < ActiveRecord::Migration[8.1]
  def change
    add_column :attachments, :order_id, :integer
  end
end
