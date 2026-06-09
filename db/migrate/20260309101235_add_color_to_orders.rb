class AddColorToOrders < ActiveRecord::Migration[8.1]
  def change
    add_column :orders, :color, :string
  end
end
