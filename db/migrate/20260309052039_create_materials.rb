class CreateMaterials < ActiveRecord::Migration[8.1]
  def change
    create_table :materials do |t|
      t.string :name
      t.string :price
      t.string :colors

      t.timestamps
    end
  end
end
