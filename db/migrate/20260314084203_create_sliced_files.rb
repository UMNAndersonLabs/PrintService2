class CreateSlicedFiles < ActiveRecord::Migration[8.1]
  def change
    create_table :sliced_files do |t|
      t.float :bambulabs
      t.float :stratasys_support
      t.float :stratasys_model
      t.float :resin
      t.integer :attachment_id
      t.foreign_key :attachments, column: :attachment_id

      t.timestamps
    end
  end
end
