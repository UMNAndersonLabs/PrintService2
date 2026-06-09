# == Schema Information
#
# Table name: printers
#
#  id         :integer          not null, primary key
#  name       :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
require "test_helper"

class PrinterTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end

#------------------------------------------------------------------------------
# Printer
#
# Name       SQL Type             Null    Primary Default
# ---------- -------------------- ------- ------- ----------
# id         INTEGER              false   true
# created_at datetime(6)          false   false
# updated_at datetime(6)          false   false
# name       varchar              true    false
#
#------------------------------------------------------------------------------
