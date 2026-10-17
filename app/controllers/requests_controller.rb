class RequestsController < ApplicationController
  before_action :set_request, only: [ :show, :accept, :reject, :confirm ]
  before_action :authenticate_credential!, only: [ :new, :create, :accept, :reject, :confirm ]

    def index
      @request = Request.all
    end

    def show
      @request = Request.find(params[:id])
    end

    def new
      @post = Post.find(params[:post_id])
        @request = Request.new(post: @post)
    end

    def create
      @post = Post.find(params[:post_id])
      @request = Request.new(request_params)
      @request.estado = "Pendiente"
      @request.solicitante = current_user
      @request.post = @post
      
      if @request.save
        redirect_to action: "show", id: @request.id
        redirect_to @request, notice: "Solicitud creada exitosamente."
      else
        render :new, status: :unprocessable_entity
      end
    end

     def accept
       @request.accept!
        redirect_to action: "show", id: @request.id, notice: "Solicitud aceptada"
    end

    def reject
      @request.reject!
        redirect_to action: "show", id: @request.id, notice: "Solicitud rechazada"
    end

    def confirm
      if @request.confirmed_by?(current_user)
        redirect_to action: "show", id: @request.id, notice: "Confirmación registrada"
        return
      end

      @request.confirm!(current_user)

      if @request.completed?
        redirect_to action: "show", id: @request.id, notice: "Intercambio completado con éxito"
      else
        redirect_to action: "show", id: @request.id, notice: "Confirmación registrada. Esperando confirmación del otro usuario."
      end
    end

    private
      def request_params
        params.require(:request).permit(:mensaje)
      end

    def set_request
      @request = Request.find(params[:id])
        unless [ @request.solicitante, @request.solicitado ].include?(current_user)
          redirect_to root_path, alert: "No autorizado"
        end
    end
end
