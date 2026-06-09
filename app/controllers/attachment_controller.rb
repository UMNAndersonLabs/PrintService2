class AttachmentController < ApplicationController
  def update
    id = params[:attachment][:id]
    @attachment = Attachment.find(id)
    order = @attachment.order
    params[:attachment][:folder].each do |file|
      sliced_file = SlicedFile.new(active_storage_attachment: file)
      sliced_file.order = order
      sliced_file.attachment = @attachment
      sliced_file.save
    end
    order.sliced_files.each do |sliced_file|
      puts sliced_file
    end
    @files = order.sliced_files
    puts "+++++++++ FILES HERE +++++++++"
    @files.each do |file|
      puts "#{file}, #{file.active_storage_attachment.filename}"
    end
    puts "+++++++++ FILES ABOVE ++++++++"
  end

  def attachment_params
    params.expect(attachment: [ folder: [ [] ] ])
  end
end
