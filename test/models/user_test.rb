require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "should save valid user" do
    user = users(:one)
    result = user.save
    assert result, "Did not save valid user"
  end

  test "should not save user without name" do
    user = users(:four)
    result = user.save
    assert_not result, "Saved the user without a name"
  end

  test "should not save user with average_rating higher than 5.0" do
    user = users(:five)
    result = user.save
    assert_not result, "Saved the user with an invalid average_rating"
  end

  test "should not save user with negative average_rating" do
    user = users(:six)
    result = user.save
    assert_not result, "Saved the user with an invalid average_rating"
  end

  test "should not save user with no status" do
    user = users(:seven)
    result = user.save
    assert_not result, "Saved the user with an invalid status"
  end

  test "should not save user without average_rating" do
    user = users(:eight)
    result = user.save
    assert_not result, "Saved the user without an average_rating"
  end

end
