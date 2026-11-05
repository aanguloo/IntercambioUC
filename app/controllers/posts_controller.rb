class PostsController < ApplicationController
  before_action :authenticate_credential!, only: [ :new, :create ]
  before_action :set_post, only: [ :edit, :update, :destroy ]
  before_action :authorize_owner!, only: [ :edit, :update, :destroy ]

  def index
    @q = Post.en_catalogo.ransack(params[:q])
    @posts = @q.result.includes(:category).order(created_at: :desc)
  end

  def create
    @post = Post.new(post_params)
    @post.estado = "Disponible"
    @post.user_id = current_user.id
    if @post.save
      redirect_to action: "show", id: @post.id, notice: "Se creó la publicación exitosamente"
    else
      @post.images.build if @post.images.none?(&:new_record?)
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


  def destroy
    @post = Post.find(params[:id])
    @post.destroy
    redirect_to posts_path, notice: "Se eliminó la publicación exitosamente"
  end

  def edit
    @post = Post.find(params[:id])
    @new_image = @post.images.build
  end

  def update
    @post = Post.find(params[:id])
    if @post.update(post_params)
      redirect_to @post, notice: "Se actualizó la publicación exitosamente"
    else
      @post.images.build if @post.images.none?(&:new_record?)
      render :edit, status: :unprocessable_entity
    end
  end

  private
    def post_params
      params.require(:post).permit(:titulo, :descripcion, :modalidad, :category_id, images_attributes: [ :file ])
    end

    def set_post
      @post = Post.find(params[:id])
    end

     def authorize_owner!
       unless @post.user == current_user || current_user.credential.role == "administrador"
         redirect_to posts_path, alert: "No autorizado"
       end
    end
end
