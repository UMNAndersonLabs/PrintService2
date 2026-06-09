require "test_helper"

class AuthSessionControllerTest < ActionDispatch::IntegrationTest
  # test "the truth" do
  #   assert true
  # end

  $hostname = "http://localhost:3000/"

  test "can access auth page" do
    get $hostname + "auth_session/new"
    assert_response :success
  end

  test "secure pages redirect to require authentication" do
    get $hostname + "material"
    assert_response :redirect
  end
end
