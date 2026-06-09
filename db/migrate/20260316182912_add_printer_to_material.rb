class AddPrinterToMaterial < ActiveRecord::Migration[8.1]
  def change
    add_column :materials, :printer_id, :integer
    add_column :printers, :name, :string
  end
end
