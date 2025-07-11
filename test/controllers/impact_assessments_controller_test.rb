require "test_helper"

class ImpactAssessmentsControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get impact_assessments_new_url
    assert_response :success
  end

  test "should get create" do
    get impact_assessments_create_url
    assert_response :success
  end

  test "should get edit" do
    get impact_assessments_edit_url
    assert_response :success
  end

  test "should get update" do
    get impact_assessments_update_url
    assert_response :success
  end
end
