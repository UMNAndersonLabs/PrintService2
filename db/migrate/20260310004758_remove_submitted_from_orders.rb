class RemoveSubmittedFromOrders < ActiveRecord::Migration[8.1]
  def change
    remove_column :orders, :submitted
  end
end
