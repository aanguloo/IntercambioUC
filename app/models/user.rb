class User < ApplicationRecord
  has_merit
  has_one :credential, dependent: :destroy
  has_many :posts, dependent: :destroy
  has_many :requests_solicitante,
           class_name: "Request",
           foreign_key: "id_requester",
           dependent: :destroy
  has_many :notifications, dependent: :destroy
  has_many :chats_as_user_one, class_name: "Chat", foreign_key: "user_one_id", dependent: :destroy
  has_many :chats_as_user_two, class_name: "Chat", foreign_key: "user_two_id", dependent: :destroy
  has_many :messages_sent, class_name: "Message", foreign_key: "sender_id", dependent: :destroy
  has_many :messages_received, class_name: "Message", foreign_key: "reciever_id", dependent: :destroy
  has_many :ratings_given, class_name: "Rating", foreign_key: "rater_id", dependent: :destroy
  has_many :ratings_received, class_name: "Rating", foreign_key: "rated_id", dependent: :destroy
  has_one :wishlist, dependent: :destroy

  has_many :reports, as: :reportable, dependent: :nullify
  has_many :reports_made, class_name: "Report", foreign_key: :reporter_id, dependent: :destroy
  has_many :reports_received, class_name: "Report", foreign_key: :reported_user_id, dependent: :destroy

  validates :average_rating, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }
  validates :status, inclusion: { in: %w[activo suspendido] }
  validates :name, :status, :average_rating, presence: true

  scope :low_average_rating, -> { where("average_rating < ?", 3) }
  # Usuarios visibles en listados: excluye a los suspendidos por un administrador.
  scope :no_suspendidos, -> { where.not(status: "suspendido") }

  def self.ransackable_attributes(_auth_object = nil)
    %w[name]
  end

  def self.ransackable_associations(_auth_object = nil)
    []
  end

  def unread_messages_count
    messages_received.where(read_at: nil).count
  end

  def suspended?
    status == "suspendido"
  end

  def suspend!
    transaction do
      posts.destroy_all
      update!(status: "suspendido")
    end
  end

  # Reactiva una cuenta suspendida. Las publicaciones borradas al suspender no se recuperan.
  def unsuspend!
    update!(status: "activo")
  end

  def reported_user
    self
    end
end
