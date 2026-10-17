class Chat < ApplicationRecord
  belongs_to :user_one, class_name: "User"
  belongs_to :user_two, class_name: "User"
  belongs_to :request, optional: true
  has_many :messages, dependent: :destroy

  def self.between(user_a, user_b)
    where(user_one_id: user_a.id, user_two_id: user_b.id)
      .or(where(user_one_id: user_b.id, user_two_id: user_a.id))
      .first
  end

  def self.find_or_create_between!(user_a, user_b)
    between(user_a, user_b) || create!(user_one: user_a, user_two: user_b)
  end

  def participant?(user)
    [ user_one_id, user_two_id ].include?(user&.id)
  end

  def other_user(user)
    user_one_id == user.id ? user_two : user_one
  end

  def last_message
    messages.max_by(&:created_at)
  end

  def unread_count_for(user)
    messages.count { |message| message.reciever_id == user.id && message.read_at.nil? }
  end
end
