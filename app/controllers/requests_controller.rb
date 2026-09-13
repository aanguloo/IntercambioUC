class RequestsController < ApplicationController
    def index
        @request = Request.all
    end

    def show
        @request = Request.find(params[:id])
    end

    def new
        @request = Request.new
    end

    def create
        @request = Request.new(request_params)
        @request.estado = "Pendiente"
        #@request.id_solicitante = current_user.id (se necesita login y Devise)
        #@request.id_solicitado = post.user (se necesita login)
        @request.id_solicitante = 1 # Hardcodeado por ahora, se necesita login y Devise
        @request.id_solicitado = 2 # Hardcodeado por ahora, se necesita login y Devise
        @request.id_publicacion = 1 # Hardcodeado por ahora, se necesita login y Devise
        if @request.save
            redirect_to action: 'show', id: @request.id
        else
            render :new, status: :unprocessable_entity
        end
    end

    private
    def request_params
        params.require(:request).permit(:id_solicitante, :id_solicitado, :id_publicacion, :mensaje)
    end
    
end
