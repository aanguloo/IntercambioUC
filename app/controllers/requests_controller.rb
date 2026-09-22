class RequestsController < ApplicationController
    before_action :authenticate_credential!, only: [:new, :create]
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
            redirect_to action: 'show', id: @request.id
        else
            render :new, status: :unprocessable_entity
        end
    end

    private
    def request_params
        params.require(:request).permit(:mensaje)
    end
    
end
