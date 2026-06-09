class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.string :printer
      t.string :material
      t.string :comments
      t.date :submitted

      t.timestamps
    end
  end
end
