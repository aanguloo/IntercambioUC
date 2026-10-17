require "test_helper"

class RatingTest < ActiveSupport::TestCase
  
  test "should save valid rating" do
    rating = ratings(:one)
    result = rating.save
    assert result, "Did not save valid rating"
  end

  test "should not save rating without rater" do
    rating = ratings(:one)
    rating.rater = nil
    result = rating.save
    assert_not result, "Saved the rating without a rater"
  end

  test "should not save rating without rated" do
    rating = ratings(:one)
    rating.rated = nil
    result = rating.save
    assert_not result, "Saved the rating without a rated user"
  end
end
