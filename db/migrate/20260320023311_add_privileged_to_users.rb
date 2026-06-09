class AddPrivilegedToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :privileged, :boolean, default: false
  end
end
