require "test_helper"

class PhaseVotersControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get phase_voters_new_url
    assert_response :success
  end

  test "should get create" do
    get phase_voters_create_url
    assert_response :success
  end

  test "should get edit" do
    get phase_voters_edit_url
    assert_response :success
  end

  test "should get update" do
    get phase_voters_update_url
    assert_response :success
  end

  test "should get destroy" do
    get phase_voters_destroy_url
    assert_response :success
  end
end
