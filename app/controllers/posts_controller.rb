class PostsController < ApplicationController
  before_action :authenticate_credential!, only: [ :new, :create ]

  def index
    @q = Post.ransack(params[:q])
    @posts = @q.result.includes(:category).order(created_at: :desc)
  end

  def create
    @post = Post.new(post_params)
    @post.estado = "Disponible"
    @post.user_id = current_user.id
    if @post.save
      redirect_to action: "show", id: @post.id, notice: "Se creó la publicación exitosamente"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @post = Post.find(params[:id])
  end

  def new
    @post = Post.new
    @post.images.build
  end

  def edit
    @post = Post.find(params[:id])
  end

  def destroy
    @post = Post.find(params[:id])
    @post.destroy
    redirect_to posts_path, notice: "Se eliminó la publicación exitosamente"
  end

  def edit
    @post = Post.find(params[:id])
  end

  def update
    @post = Post.find(params[:id])
    if @post.update(post_params)
      redirect_to @post, notice: "Se actualizó la publicación exitosamente"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private
    def post_params
      params.require(:post).permit(:titulo, :descripcion, :modalidad, :category_id, images_attributes: [:file])
    end
end
