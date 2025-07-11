require "test_helper"

class VotingPhasesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get voting_phases_index_url
    assert_response :success
  end

  test "should get show" do
    get voting_phases_show_url
    assert_response :success
  end

  test "should get new" do
    get voting_phases_new_url
    assert_response :success
  end

  test "should get create" do
    get voting_phases_create_url
    assert_response :success
  end

  test "should get edit" do
    get voting_phases_edit_url
    assert_response :success
  end

  test "should get update" do
    get voting_phases_update_url
    assert_response :success
  end

  test "should get destroy" do
    get voting_phases_destroy_url
    assert_response :success
  end
end
