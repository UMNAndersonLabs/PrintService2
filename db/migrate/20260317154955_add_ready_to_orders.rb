class AddReadyToOrders < ActiveRecord::Migration[8.1]
  def change
    add_column :orders, :ready, :boolean, default: false, null: false
  end
end
