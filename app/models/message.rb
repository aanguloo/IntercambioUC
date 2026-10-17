class Message < ApplicationRecord
  belongs_to :chat, touch: true
  belongs_to :sender, class_name: "User", foreign_key: "sender_id"
  belongs_to :reciever, class_name: "User", foreign_key: "reciever_id"

  validates :mensaje, presence: true

  after_create_commit :broadcast_to_chat

  private

    def broadcast_to_chat
      broadcast_append_to chat, target: "messages", partial: "messages/message", locals: { message: self }
    end
end
