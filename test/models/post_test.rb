require "test_helper"

class PostTest < ActiveSupport::TestCase
  

  test "should save valid post" do
    post = posts(:one)
    result = post.save
    assert result, "Did not save valid post"
  end

  test "should not save post with blank title" do
    post = posts(:two)
    result = post.save
    assert_not result, "Saved post with blank title"
  end

  test "should not save post with blank description" do 
    post = posts(:three)
    result = post.save
    assert_not result, "Saved post with blank description"
  end

  test "should not save post with blank modalidad" do
    post = posts(:four)
    result = post.save
    assert_not result, "Saved post with blank modalidad"
  end


  test "should not save post with blank user_id" do
    post = posts(:one)
    post.user = nil
    result = post.save
    assert_not result, "Saved post with blank user_id"
  end
  test "should not save post with blank category_id" do
    post = posts(:one)
    post.category = nil
    result = post.save
    assert_not result, "Saved post with blank category_id"
  end
end
