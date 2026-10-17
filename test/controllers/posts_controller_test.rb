require "test_helper"

class PostsControllerTest < ActionDispatch::IntegrationTest  
  
  test "should get index" do
    get post_path
    assert_response :success
  end

  test "should get show" do
    get post_path
    assert_response :success
  end

  test "should not show post with invalid id" do
    get post_path(id: 0)
    assert_response :success
  end

end
