class AddArchivedToOrders < ActiveRecord::Migration[8.1]
  def change
    add_column :orders, :archived, :boolean, default: false
    add_column :orders, :archived_at, :datetime
  end
end
