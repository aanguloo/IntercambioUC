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
  end

  def edit
    @post = Post.find(params[:id])
  end
  
  private
    def post_params
      params.require(:post).permit(:titulo, :descripcion, :modalidad, :category_id) # agregar fecha
    end
end
