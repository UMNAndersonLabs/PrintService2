# == Schema Information
#
# Table name: tabs
#
#  id         :integer          not null, primary key
#  account    :string
#  amount_due :float
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  user_id    :integer
#
class Tab < ApplicationRecord
  belongs_to :User
  validates :amount_due, numericality: { greater_than_or_equal_to: 0 }
  validates :account, presence: true,
            format: { with: ApplicationController::PAYMENT_REGEX }
end
