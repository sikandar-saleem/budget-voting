require "test_helper"

class PhaseRulesControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get phase_rules_new_url
    assert_response :success
  end

  test "should get create" do
    get phase_rules_create_url
    assert_response :success
  end

  test "should get edit" do
    get phase_rules_edit_url
    assert_response :success
  end

  test "should get update" do
    get phase_rules_update_url
    assert_response :success
  end

  test "should get destroy" do
    get phase_rules_destroy_url
    assert_response :success
  end
end
