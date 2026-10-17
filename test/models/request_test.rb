require "test_helper"

class RequestTest < ActiveSupport::TestCase

  test "should save valid request" do
    request = requests(:one)
    result = request.save
    assert result, "Saved valid request"
  end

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

  test "should not save if requester is post owner" do
    post = posts(:one)
    assert_not_nil post.user
    request = Request.new(post: post, solicitante: post.user, mensaje: "Hola")
    result = request.save
    assert_not result, "Saved request from the post owner"
    assert_includes request.errors[:base], "No puedes solicitar tu propia publicación"
  end

  test "should not save request when post is not available" do
    post = posts(:one)
    post.update_column(:estado, "Prestado")
    request = Request.new(post: post, solicitante: users(:two), mensaje: "Hola")
    result = request.save
    assert_not result, "Saved request for an unavailable post"
  end
end

