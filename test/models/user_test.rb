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
require "test_helper"

class UserTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end

  test "can save user" do
    assert User.create(name: "Harley Peterson",
                       email_address: "pet05059@umn.edu",
                       google_id: "116806425355346955421",
                       email_verified: true,
                       locale: nil,
                       given_name: "Harley",
                       family_name: "Peterson",
                       privileged: true)
  end

  test "name is required" do
    # name is required
    assert_not User.new(email_address: "pet05059@umn.edu",
                        google_id: "116806425355346955421",
                        email_verified: true,
                        locale: nil,
                        given_name: "Harley",
                        family_name: "Peterson",
                        privileged: true).valid?
  end
  test "email is required" do
    # email is required
    assert_not User.new(name: "Harley Peterson",
                        google_id: "116806425355346955421",
                        email_verified: true,
                        locale: nil,
                        given_name: "Harley",
                        family_name: "Peterson",
                        privileged: true).valid?
  end
  test "google id is required" do
    # google id is required
    assert_not User.new(name: "Harley Peterson",
                        email_address: "pet05059@umn.edu",
                        email_verified: true,
                        locale: nil,
                        given_name: "Harley",
                        family_name: "Peterson",
                        privileged: true).valid?
  end
end
