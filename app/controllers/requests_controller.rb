class RequestsController < ApplicationController
  before_action :authenticate_credential!, only: [ :new, :create, :index, :show, :accept, :reject, :confirm, :cancel ]
  before_action :set_request, only: [ :show, :accept, :reject, :confirm ]
  before_action :authorize_solicitado!, only: [ :accept, :reject ]
  before_action :set_post, only: [ :new, :create ]
  before_action :prevent_own_post_request, only: [ :new, :create ]

  def index
    @requests = Request.active
                       .left_joins(:post)
                       .where("requests.id_requester = :user_id OR posts.user_id = :user_id", user_id: current_user.id)
                       .includes(:post, :solicitante)
                       .order(created_at: :desc)
  end

  def show
  end

  def new
    @request = Request.new(post: @post)
  end

  def create
    @request = Request.new(request_params)
    @request.estado = "Pendiente"
    @request.solicitante = current_user
    @request.post = @post

    if @request.save
      redirect_to action: "show", id: @request.id
    else
      render :new, status: :unprocessable_entity
    end
  end

  def accept
    if @request.solicitado == current_user && @request.pending?
      @request.accept!
      redirect_to action: "show", id: @request.id, notice: "Solicitud aceptada"
    else
      redirect_to root_path, alert: "No autorizado"
    end
  end

  def reject
    if @request.solicitado == current_user && @request.pending?
      @request.reject!
      redirect_to notifications_path, notice: "Solicitud rechazada"
    else
      redirect_to root_path, alert: "No autorizado"
    end
  end

  def confirm
    if @request.confirmed_by?(current_user)
      redirect_to action: "show", id: @request.id, notice: "Confirmación registrada"
      return
    end

    @request.confirm!(current_user)

    if @request.completed?
      mensaje = if @request.prestamo?
        "Devolución confirmada. El artículo vuelve a estar disponible"
      else
        "Intercambio completado con éxito"
      end
      redirect_to action: "show", id: @request.id, notice: mensaje
    else
      redirect_to action: "show", id: @request.id,
                  notice: "Confirmación registrada. Esperando confirmación del otro usuario."
    end
  end

  def cancel
    @solicitud = Request.find(params[:id])
    @solicitud.cancel!(current_user)
    redirect_back fallback_location: historial_transacciones_path, notice: "Solicitud cancelada"
    rescue ArgumentError => e
      redirect_back fallback_location: root_path, alert: e.message
  end


  private

    def request_params
      params.require(:request).permit(:mensaje)
    end

  def set_post
    @post = Post.find(params[:post_id])
  end

  # El dueño de la publicación no puede solicitarla: se le devuelve a la publicación.
  def prevent_own_post_request
    redirect_to post_path(@post) if @post.user == current_user
  end

  def set_request
    @request = Request.find(params[:id])
    return if [ @request.solicitante, @request.solicitado ].include?(current_user)

    redirect_to root_path, alert: "No autorizado"
  end

  def authorize_solicitado!
    return if current_user == @request.solicitado

    redirect_to post_request_path(@request.post, @request), alert: "Solo el dueño de la publicación puede hacer esto"
  end
end
