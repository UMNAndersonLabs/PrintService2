class AddPaymentStringToOrders < ActiveRecord::Migration[8.1]
  def change
    add_column :orders, :payment, :string
  end
end
