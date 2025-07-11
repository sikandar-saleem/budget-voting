require "test_helper"

class PhaseTransitionsControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get phase_transitions_new_url
    assert_response :success
  end

  test "should get create" do
    get phase_transitions_create_url
    assert_response :success
  end

  test "should get edit" do
    get phase_transitions_edit_url
    assert_response :success
  end

  test "should get update" do
    get phase_transitions_update_url
    assert_response :success
  end

  test "should get destroy" do
    get phase_transitions_destroy_url
    assert_response :success
  end
end
