class PostsController < ApplicationController
  def index
    @posts = Post.all.order(created_at: :desc)
  end

  def create
    @post = Post.new(post_params)
    @post.estado = "Disponible"
    #@post.usuario_id = current_user.id (se necesita login y Devise)
    if @post.save
      redirect_to action: 'show', id: @post.id, notice: 'Se creó la publicación exitosamente'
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
    params.require(:post).permit(:titulo, :descripcion, :modalidad, :categoria, :user_id) #agregar fecha
  end

end
