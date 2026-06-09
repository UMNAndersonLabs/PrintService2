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
require "test_helper"

class TabTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
  test "order save generates tab" do
    order = Order.find(7)
    assert order.sliced_files.first!.present?
    # order.sliced_files.first!.active_storage_attachment.attach(File.open('test/fixtures/files/3DBenchy.stl'))
    puts order.sliced_files.first!.active_storage_attachment.blank?
    puts order.sliced_files.first!.active_storage_attachment.present?
    #    assert order.sliced_files.first!.active_storage_attachment.filename.present?
    assert order.valid?
    assert order.save
    payment = order.payment
    puts Tab.all.as_json
    assert tab = Tab.find_by(account: payment)
    assert tab.amount_due >= 10
  end
end
