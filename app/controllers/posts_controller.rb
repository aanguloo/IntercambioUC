class PostsController < ApplicationController
  def index
    @post = Post.all
  end

  def create
    @post = Post.new(post_params)
    if @post.save
      redirect_to @post, notice: 'Se creó la publicación exitosamente'
      #crear post
    else
      render :formulario, status: :unprocessable_entity
    end

  def show
    @post = Post.find(params[:id])
  end

  def new
    @post = Post.new
  end

  def edit
    @post = Post.find(params[:id])
  end

  private
  def posts_params
    params.require(:post).permit(:titulo, :descripcion, :user_id, :modalidad, :categoria, :fecha)
  end

end
