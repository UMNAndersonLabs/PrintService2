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
require "test_helper"

class AttachmentTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end

#------------------------------------------------------------------------------
# Attachment
#
# Name       SQL Type             Null    Primary Default
# ---------- -------------------- ------- ------- ----------
# id         INTEGER              false   true
# created_at datetime(6)          false   false
# updated_at datetime(6)          false   false
# uuid       varchar              false   false
# order_id   INTEGER              true    false
#
#------------------------------------------------------------------------------
