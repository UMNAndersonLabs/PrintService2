class ChangeMaterialPriceToFloat < ActiveRecord::Migration[8.1]
  def change
    change_column :materials, :price, :float
  end
end
