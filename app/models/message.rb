class Message < ApplicationRecord
  belongs_to :chat, touch: true
  belongs_to :sender, class_name: "User", foreign_key: "sender_id"
  belongs_to :reciever, class_name: "User", foreign_key: "reciever_id"

  has_many :reports, as: :reportable, dependent: :nullify

  validates :mensaje, presence: true

  after_create_commit :broadcast_to_chat

  def reported_user
    sender
  end

  private

    def broadcast_to_chat
      [ chat.user_one, chat.user_two ].each do |participant|
        broadcast_append_to [ chat, participant ],
                            target: "messages",
                            partial: "messages/message",
                            locals: { message: self, current_user: participant }
      end
    end
end
