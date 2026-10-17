class ChatsController < ApplicationController
  before_action :authenticate_credential!, only: [ :index, :show ]

  def index
    @chats = Chat.where("user_one_id = :id OR user_two_id = :id", id: current_user.id)
                 .includes(:user_one, :user_two, :messages, request: :post)
                 .order(updated_at: :desc)
  end

  def show
    @chat = Chat.find(params[:id])
    return redirect_to(chats_path, alert: "No autorizado") unless @chat.participant?(current_user)

    @chat.messages.where(reciever_id: current_user.id, read_at: nil).update_all(read_at: Time.current)

    @other_user = @chat.other_user(current_user)
    @messages = @chat.messages.includes(:sender).order(:created_at)
  end

  def create
    other_user = User.find(params[:user_id])
    return redirect_back(fallback_location: root_path,
                         alert: "No puedes chatear contigo mismo") if other_user == current_user

    chat = Chat.find_or_create_between!(current_user, other_user)
    redirect_to chat_path(chat)
  end
end
