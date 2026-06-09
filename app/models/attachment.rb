# == Schema Information
#
# Table name: attachments
#
#  id         :integer          not null, primary key
#  uuid       :string           not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  order_id   :integer
#
class Attachment < ApplicationRecord
  has_many :sliced_files, dependent: :destroy
  belongs_to :order
  before_save :generate_uuid

  validates :order, presence: true

  private

  def generate_uuid
    self.uuid ||= SecureRandom.uuid
  end
end
