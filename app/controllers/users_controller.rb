class UsersController < ApplicationController
    before_action :authenticate_credential!

    def index
        @q = User.ransack(params[:q])
        @users = @q.result.where.not(id: current_user.id).order(created_at: :desc)
    end
    

    def show
        @user = User.find(params[:id])
        @post_activos = @user.posts.where(estado: "Disponible").order(created_at: :desc)
    end

    def profile
        @user = current_user
        @post_activos= @user.posts.where(estado: "Disponible").order(created_at: :desc)
        render :show
    end
end
