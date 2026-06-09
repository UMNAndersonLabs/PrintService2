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
require "test_helper"

class MaterialTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
