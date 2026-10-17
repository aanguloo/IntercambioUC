require "test_helper"

class MessageTest < ActiveSupport::TestCase
  test "should save valid message" do
    message = messages(:one)
    result = message.save
    assert result, "Did not save valid message"
  end

  test "should not save message without mensaje" do
    message = messages(:three)
    result = message.save
    assert_not result, "Saved the message without a mensaje"
  end

  test "should not save message without sender" do
    message = messages(:two)
    message.sender = nil
    result = message.save
    assert_not result, "Saved the message without a sender"
  end

  test "should not save message without reciever" do
    message = messages(:two)
    message.reciever = nil
    result = message.save
    assert_not result, "Saved the message without a reciever"
  end
  
end
