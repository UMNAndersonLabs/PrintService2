class AddMaterialIdToOrders < ActiveRecord::Migration[8.1]
  def change
    add_column :orders, :material_id, :integer
  end
end
