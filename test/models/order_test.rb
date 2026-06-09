# == Schema Information
#
# Table name: orders
#
#  id            :integer          not null, primary key
#  archived      :boolean          default(FALSE)
#  archived_at   :datetime
#  color         :string
#  comments      :string
#  material      :string
#  payment       :string
#  ready         :boolean          default(FALSE), not null
#  created_at    :datetime         not null
#  updated_at    :datetime         not null
#  attachment_id :integer
#  material_id   :integer
#  user_id       :integer
#
# Indexes
#
#  index_orders_on_attachment_id  (attachment_id)
#
# Foreign Keys
#
#  attachment_id  (attachment_id => attachments.id)
#  attachment_id  (attachment_id => attachments.id)
#
require "test_helper"

class OrderTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
  test "can save order" do
    assert Order.find(1).valid?
  end

  test "can save archived order" do
    assert Order.find(2).valid?
  end

  test "cannot save order with too long student id" do
    assert_not Order.find(3).valid?
  end

  test "cannot save order with too short student id" do
    assert_not Order.find(4).valid?
  end

  test "cannot save order with invalid EFS" do
    assert_not Order.find(5).valid?
  end

  test "can save order with valid EFS" do
    assert Order.find(6).valid?
  end
end
