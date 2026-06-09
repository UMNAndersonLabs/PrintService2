# == Schema Information
#
# Table name: sliced_files
#
#  id                :integer          not null, primary key
#  bambulabs         :float
#  resin             :float
#  stratasys_model   :float
#  stratasys_support :float
#  created_at        :datetime         not null
#  updated_at        :datetime         not null
#  attachment_id     :integer
#  order_id          :integer
#
# Foreign Keys
#
#  order_id  (order_id => orders.id)
#
#  order_id  (order_id => orders.id)

require "zip"

class SlicedFile < ApplicationRecord
  has_one_attached :active_storage_attachment
  validates :active_storage_attachment, presence: true
  # Programmatically define database validation for filenames based off of global var.
  validates :active_storage_attachment, content_type: Regexp.new(ApplicationController::THREEDOBJ.join("|"), Regexp::IGNORECASE)
  belongs_to :order
  belongs_to :attachment
  validates :attachment, presence: true
  validates :active_storage_attachment, presence: true
  validates :order, presence: true
  # TODO: More slicer functions.
  after_commit :generate_cost_estimate, on: :create

  $lock = Thread::Mutex.new

  def generate_cost_estimate
    puts "==== GENERATING COST ESTIMATE ===="
    puts "INFO {sliced_file_id: #{self.id}, filename: #{self.active_storage_attachment.filename}}, order_id: #{self.order.id}, attachment_id: #{self.attachment.id}}"
    Thread.new do
      Rails.application.executor.wrap do
        @volume_bbstudio
        $lock.synchronize do
          @volume_bbstudio = bambu_studio_process
        end
        if @volume_bbstudio.nil?
          @volume_bbstudio = -101 # error, unable to slice
        end
        self.update_column(:bambulabs, @volume_bbstudio)
      end
    end

    Thread.new do
      Rails.application.executor.wrap do
        @volume_sla
        # $lock.synchronize do
        @volume_sla = prusa_sla_process
        # end
        if @volume_sla.nil?
          @volume_sla = -101 # error, unable to slice
        end
        self.update_column(:resin, @volume_sla)
      end
    end
  end

  def bambu_studio_process
    @output = ""
    total_grams = 0
    file = self.active_storage_attachment
    key = file.key
    path = ActiveStorage::Blob.service.path_for(key)
    path_with_filename = "./TMP_STL/#{key}.#{file.filename.extension}"
    FileUtils.cp(path, path_with_filename)
    # --load-filaments \"./bbstudio/filament.json\"
    # ./bbstudio/machine.json
    # ./bbstudio/process.json
    puts "slicing"
    # TODO: Move to text/config/settings file?
    settings = " --debug 1 --orient 1 --arrange 1 --load-filaments \"./bbstudio/filament.json\" --load-settings \"./bbstudio/machine.json;./bbstudio/process.json\" --slice 0"
    begin
      @output = `./bbstudio/bin/bambu-studio #{settings} --outputdir \"#{path_with_filename}.gcode\" \"#{path_with_filename}\"`
      puts "done slicing"
      results_file = File.open "#{path_with_filename}.gcode/result.json"
      results_json = JSON.load results_file
      results_json["sliced_plates"].each do |plate|
        plate["filaments"].each do |filament|
          # Assume Bambu prints are single MATERIAL (not color)
          total_grams += filament["total_used_g"]
        end
      end
    rescue Exception => e
      puts e
    end
    if File.exist? path_with_filename
      FileUtils.rm(path_with_filename)
    end
    if File.exist? "#{path_with_filename}.gcode"
      FileUtils.rm_r("#{path_with_filename}.gcode")
    end
    puts "==================="
    puts "Total grams: #{total_grams}"
    total_grams
  end

  def prusa_sla_process
    total_grams = 0
    file = self.active_storage_attachment
    key = file.key
    path = ActiveStorage::Blob.service.path_for(key)
    path_with_filename = "./TMP_STL/#{key}.#{file.filename.extension}"
    output_path = "#{path_with_filename}.sl1s"
    FileUtils.cp(path, path_with_filename)
    puts "slicing SLA"
    # TODO: Move to text/config/settings file?
    settings = " --slice --printer-technology SLA --load ./bbstudio/prusaConfig.ini "
    output = `prusa-slicer #{settings} --output \"#{output_path}\" \"#{path_with_filename}\"`
    puts "done slicing SLA"
    Zip::File.open("#{output_path}") do |zipfile|
      zipfile.each do |file|
        if (file.name = "config.ini")
          file.extract("#{output_path}.config.ini")
          results_file = File.open "#{output_path}.config.ini"
          volume_line = results_file.grep(/usedMaterial/)
          puts volume_line.first.delete("usedMaterial = ")
          total_grams += volume_line.first.delete("usedMaterial = ").to_f
          break
        end
      end
    end
    if File.exist? path_with_filename
      FileUtils.rm(path_with_filename)
    end
    if File.exist? "#{output_path}"
      FileUtils.rm_r("#{output_path}")
    end
    if File.exist? "#{output_path}.config.ini"
      FileUtils.rm_r("#{output_path}.config.ini")
    end
    puts "==================="
    puts "Total grams: #{total_grams}"
    total_grams
  end
end
