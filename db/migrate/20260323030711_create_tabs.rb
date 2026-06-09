class CreateTabs < ActiveRecord::Migration[8.1]
  def change
    create_table :tabs do |t|
      t.string :account
      t.float :amount_due
      t.integer :user_id

      t.timestamps
    end
    remove_column :users, :usage, :float
  end
end
