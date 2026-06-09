class SlicedFileController < ApplicationController
  def delete
    @file = SlicedFile.find(params[:id])
    if @file.present?
      puts @file.active_storage_attachment.filename
      @file.delete
    end
  end
end
