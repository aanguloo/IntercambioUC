class MessagesController < ApplicationController
    #revisar
    def index
        @messages = Message.where("sender_id = ? OR reciever_id = ?", current_user.id, current_user.id)
    end

    def show
        @message = Message.find(params[:id])
        if @message.sender != current_user && @message.reciever != current_user
            redirect_to messages_path, alert: "No autorizado"
        end
    end

    def new
        @chat = Chat.find(params[:chat_id])
        @message = Message.new(chat: @chat)
    end

    def create
        @chat = Chat.find(params[:chat_id])
        @message = Message.new(message_params)
        @message.sender = current_user
        if @chat.user_one == current_user
            @message.reciever = @chat.user_two
        else
            @message.reciever = @chat.user_one
        end
        @message.chat = @chat
        if @message.save
            redirect_to chat_path(@chat), notice: "Mensaje enviado"
        else
            render :new, status: :unprocessable_entity
        end
    end

    private

    def message_params
        params.require(:message).permit(:content)
    end
end
