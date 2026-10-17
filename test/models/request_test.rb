require "test_helper"

class RequestTest < ActiveSupport::TestCase

  test "should not save blank request" do
    request = requests(:two)
    result = request.save
    assert_not result, "Saved blank request"
  end

  test "should not save request without requester" do
    request = requests(:one)
    request.id_requester = nil
    result = request.save
    assert_not result, "Saved request without requester"
  end


  test "should not save request without post" do
    request = requests(:one)
    request.post = nil
    result = request.save
    assert_not result, "Saved request without post"
  end
end


