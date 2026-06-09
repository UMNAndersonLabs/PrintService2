class AddHiddenToMaterials < ActiveRecord::Migration[8.1]
  def change
    add_column :materials, :hidden, :boolean
  end
end
