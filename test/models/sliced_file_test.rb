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
require "test_helper"

class SlicedFileTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end

#------------------------------------------------------------------------------
# SlicedFile
#
# Name              SQL Type             Null    Primary Default
# ----------------- -------------------- ------- ------- ----------
# id                INTEGER              false   true
# bambulabs         float                true    false
# stratasys_support float                true    false
# stratasys_model   float                true    false
# resin             float                true    false
# created_at        datetime(6)          false   false
# updated_at        datetime(6)          false   false
# order_id          INTEGER              true    false
# attachment_id     INTEGER              true    false
#
#------------------------------------------------------------------------------
