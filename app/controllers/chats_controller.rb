class ChatsController < ApplicationController
    before_action :authenticate_credential!, only: [:index, :show]
    def index
        @chats = Chat.where("user_one_id = ? OR user_two_id = ?", current_user.id, current_user.id)
    end

    def show
        @chat = Chat.find(params[:id])
        if @chat.user_one != current_user && @chat.user_two != current_user
            redirect_to chats_path, alert: "No autorizado"
        end
    end
end
