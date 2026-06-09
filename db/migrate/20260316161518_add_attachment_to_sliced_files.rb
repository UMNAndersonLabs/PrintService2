class AddAttachmentToSlicedFiles < ActiveRecord::Migration[8.1]
  def change
    add_column :sliced_files, :attachment_id, :integer
  end
end
