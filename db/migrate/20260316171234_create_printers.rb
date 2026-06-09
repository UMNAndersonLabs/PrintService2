class CreatePrinters < ActiveRecord::Migration[8.1]
  def change
    create_table :printers do |t|
      t.timestamps
    end
  end
end
