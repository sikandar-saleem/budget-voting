require "test_helper"

class BudgetLimitsControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get budget_limits_new_url
    assert_response :success
  end

  test "should get create" do
    get budget_limits_create_url
    assert_response :success
  end

  test "should get edit" do
    get budget_limits_edit_url
    assert_response :success
  end

  test "should get update" do
    get budget_limits_update_url
    assert_response :success
  end
end
