# == Schema Information
#
# Table name: auth_sessions
#
#  id         :integer          not null, primary key
#  expiry     :datetime
#  uuid       :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  user_id    :integer
#
class AuthSession < ApplicationRecord
  before_save :generate_uuid
  belongs_to :user
  # validates :uuid, presence: true, uniqueness: true
  validates :user, presence: true
  validates :expiry, presence: true

  def generate_uuid
    if self.uuid.nil? || self.uuid == "NULL"
      self.uuid = SecureRandom.uuid
    end
  end

  def find_user(uuid)
    if uuid == self.uuid
      puts "Valid UUID"
      return self.expiry > Time.now ? self.user : nil
    end
    puts "Invalid UUID"
    nil
  end
end
