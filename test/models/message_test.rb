require "test_helper"

class MessageTest < ActiveSupport::TestCase
  test "should save valid message" do
    message = messages(:one)
    result = message.save
    assert result, "Did not save valid message"
  end
end
