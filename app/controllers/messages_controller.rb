class MessagesController < ApplicationController
  before_action :authenticate_credential!
  before_action :set_chat

  def create
    @message = @chat.messages.new(message_params)
    @message.sender = current_user
    @message.reciever = @chat.other_user(current_user)

    if @message.save
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: [
            turbo_stream.append("messages", partial: "messages/message", locals: { message: @message }),
            form_stream(Message.new)
          ]
        end
        format.html { redirect_to chat_path(@chat) }
      end
    else
      respond_to do |format|
        format.turbo_stream { render turbo_stream: form_stream(@message), status: :unprocessable_entity }
        format.html { redirect_to chat_path(@chat), alert: "El mensaje no puede estar vacío" }
      end
    end
  end

  private

    def set_chat
      @chat = Chat.find(params[:chat_id])
      redirect_to chats_path, alert: "No autorizado" unless @chat.participant?(current_user)
    end

  def message_params
    params.require(:message).permit(:mensaje)
  end

  def form_stream(message)
    turbo_stream.replace("message_form", partial: "messages/form", locals: { chat: @chat, message: message })
  end
end
