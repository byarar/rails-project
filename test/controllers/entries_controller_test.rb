require 'test_helper'

class EntriesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = users(:one)
  end

  test "should get index" do
    entry1 = Entry.create(title: "Entry 1", body: "Body 1")
    entry2 = Entry.create(title: "Entry 2", body: "Body 2")

    get root_url
    assert_response :success
    assert_match "Entry 1", response.body
    assert_match "Entry 2", response.body
  end

  test "should get new" do
    sign_in @user
    get new_entry_url
    assert_response :success
  end

  test "should redirect new when not signed in" do
    get new_entry_url
    assert_response :redirect
    assert_redirected_to new_user_session_path
  end

  test "should create entry when signed in" do
    sign_in @user
    assert_difference('Entry.count', 1) do
      post entries_url, params: { entry: { title: "New Entry", body: "New Body" } }
    end
    assert_response :success
  end

  test "should not create entry when not signed in" do
    assert_no_difference('Entry.count') do
      post entries_url, params: { entry: { title: "Blocked Entry", body: "Should not work" } }
    end
    assert_redirected_to new_user_session_path
  end
end
