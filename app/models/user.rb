# == Schema Information
#
# Table name: users
#
#  id             :integer          not null, primary key
#  avatar_url     :string
#  email_address  :string           not null
#  email_verified :boolean
#  family_name    :string
#  given_name     :string
#  locale         :string
#  name           :string
#  privileged     :boolean          default(FALSE)
#  created_at     :datetime         not null
#  updated_at     :datetime         not null
#  google_id      :string           not null
#
class User < ApplicationRecord
  has_many :auth_sessions, dependent: :destroy
  validates :name, presence: true
  validates :email_address, presence: true
  validates :google_id, presence: true
end
