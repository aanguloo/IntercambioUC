require "test_helper"

class NotificationTest < ActiveSupport::TestCase
  test "should save valid notification" do
    notification = notifications(:one)
    result = notification.save
    assert result, "Failed to save valid notification"
  end

  test "should not save notification with blank user_id" do
    notification = Notification.new(request: requests(:one), read: false)
    notification.user = nil
    assert_not notification.valid?
    assert_includes notification.errors[:user], "debe existir"
  end

  test "should not save notification with blank request_id" do
    notification = Notification.new(user: users(:one), read: false)
    notification.request = nil
    assert_not notification.valid?
    assert_includes notification.errors[:request], "debe existir"
  end
end
