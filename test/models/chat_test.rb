require "test_helper"

class ChatTest < ActiveSupport::TestCase
  
  test "should save valid chat" do
    chat = chats(:one)
    result = chat.save
    assert result, "Did not save valid chat"
  end

  test "should not save chat with blank user_one_id" do
    chat = chats(:one)
    chat.user_one = nil
    result = chat.save
    assert_not result, "Saved chat with blank user_one_id"
  end

  test "should not save chat with blank user_two_id" do
    chat = chats(:one)
    chat.user_two = nil
    result = chat.save
    assert_not result, "Saved chat with blank user_two_id"
  end

  test "should not save chat with blank request_id" do
    chat = chats(:one)
    chat.request = nil
    result = chat.save
    assert_not result, "Saved chat with blank request_id"
  end

end
