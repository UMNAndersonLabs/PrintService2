# == Schema Information
#
# Table name: materials
#
#  id         :integer          not null, primary key
#  colors     :string
#  hidden     :boolean
#  name       :string
#  price      :float
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  printer_id :integer
#
class Material < ApplicationRecord
  belongs_to :printer
  has_many :orders
  validates :name, presence: true
  validates :price, presence: true
  validates :colors, presence: true
  before_save :auto_format

  def auto_format
    self.colors = self.colors.to_s.gsub(",", ", ").titlecase.gsub(", ", ",").gsub(" ,", ",")
  end
end
