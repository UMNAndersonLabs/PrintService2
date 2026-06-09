# == Schema Information
#
# Table name: orders
#
#  id            :integer          not null, primary key
#  archived      :boolean          default(FALSE)
#  archived_at   :datetime
#  color         :string
#  comments      :string
#  material      :string
#  payment       :string
#  ready         :boolean          default(FALSE), not null
#  created_at    :datetime         not null
#  updated_at    :datetime         not null
#  attachment_id :integer
#  material_id   :integer
#  user_id       :integer
#
# Indexes
#
#  index_orders_on_attachment_id  (attachment_id)
#
# Foreign Keys
#
#  attachment_id  (attachment_id => attachments.id)
#  attachment_id  (attachment_id => attachments.id)
#
require "trello"

class Order < ApplicationRecord
  has_many :sliced_files, dependent: :destroy
  has_one :attachment, dependent: :destroy
  belongs_to :material, optional: false
  belongs_to :user, optional: false
  validates :material, presence: true
  validates :user, presence: true
  validates :attachment, presence: true
  validates :payment, allow_nil: true,
            format: { with: ApplicationController::PAYMENT_REGEX }
  after_commit :send_to_trello, on: :update, if: -> { self.ready && !self.archived }

  Trello.configure do |config|
    config.http_client = "faraday"
    config.developer_public_key = Rails.application.credentials.dig(:trello, :api_key) # The "key" from step 1
    config.member_token = Rails.application.credentials.dig(:trello, :member_token) # The token from step 2.
  end

  BOARD_ID = "69afaaf83aba2750ddce9c2a"
  LIST_UNPROCESSED = "69afaaf83aba2750ddce9c41"

  def send_to_trello
    self.ready = false
    self.save # Only update once per submission
    cost = 0
    volume_valid = true
    material = self.material
    printer = material.printer
    ActiveStorage::Current.url_options = { host: "localhost", port: 3000 }
    new_card = Trello::Card.create name: self.user.name, board_id: BOARD_ID, list_id: LIST_UNPROCESSED
    new_card.desc = self.comments
    puts "Attaching files"
    self.sliced_files.each do |file|
      if printer.name == "Bambu Labs"
        cost += file.bambulabs * material.price
      elsif printer.name == "Stratasys"
        cost += file.stratasys_model * material.price
        cost += file.stratasys_support * Material.find_by(name: "QSR").price
      elsif printer.name == "Elegoo"
        cost += file.resin * material.price
      else
        puts "ERROR: UNKNOWN PRINTER IN ORDER.RB WHILE SENDING TO TRELLO"
        volume_valid = false
      end
      # TODO: Fix this indexing messssss
      file = file.active_storage_attachment
      puts file.filename
      begin
        new_card.add_attachment(file.url, file.filename)
      rescue Exception => e
        puts e
      end
    end
    # Add the cost estimate to the trello card
    # We can probably use this to charge users
    cost = cost.round(2)
    trello_volume_text = volume_valid ? "#{cost}$" : "Manual Estimate Required"
    trello_cost = Trello::CustomFieldItem.new(value: { "text" => trello_volume_text }, model_id: new_card.id, custom_field_id: "69b9c50b52e6e601ecc99f08")
    trello_cost.save
    # Add the form payment info to the trello card
    payment_info = Trello::CustomFieldItem.new(value: { "text" => self.payment }, model_id: new_card.id, custom_field_id: "69b9c82dd60b17e7192108fb")
    payment_info.save
    new_card.save

    UserMailer.order_confirmation(self, trello_volume_text).deliver_now

    if (tab = Tab.find_by(account: self.payment))
      tab.amount_due += cost
      tab.user = self.user
      puts cost
      puts tab.to_json
      puts tab.valid?
      puts tab.errors.to_json
      tab.save
    else
      tab = Tab.new(amount_due: cost, user: self.user, account: self.payment)
      tab.save
    end

    self.archived_at = Time.now
    self.archived = true
    self.save
  end
end
