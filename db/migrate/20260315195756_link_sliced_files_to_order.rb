class LinkSlicedFilesToOrder < ActiveRecord::Migration[8.1]
  def change
    remove_column :sliced_files, :attachment_id, :integer
    # remove_foreign_key :sliced_files, :attachments
    add_column :sliced_files, :order_id, :integer
    add_foreign_key :sliced_files, :orders
  end
end
