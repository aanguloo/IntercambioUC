require "test_helper"

class PostsControllerTest < ActionDispatch::IntegrationTest  
  
  test "should get index" do
    get posts_index_url
    assert_response :success
  end

  test "should get show" do
    get posts_show_url
    assert_response :success
  end

  test "should get new" do
    get posts_new_url
    assert_response :success
  end

  test "should get edit" do
    get posts_edit_url
    assert_response :success
  end

  test "should create post" do
    assert_difference('Post.count') do
      post posts_url, params: { post: { titulo: "Post", descripcion: "Post de prueba", estado: "Disponible", user_id: 1, modalidad: "Prestamo", category_id: 1 } }
    end

    assert_redirected_to post_url(Post.last)
  end

  test "should update post" do
    @post = Post.create(titulo: "Post", descripcion: "Post de prueba", estado: "Disponible", user_id: 1, modalidad: "Prestamo", category_id: 1)
    patch post_url(posts(:one)), params: { post: { titulo: "Updated Title" } }
    assert_redirected_to post_url(posts(:one))
  end
end
