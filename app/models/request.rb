class Request < ApplicationRecord
  belongs_to :solicitante, class_name: "User", foreign_key: "id_requester"
  belongs_to :post

  validates :mensaje, presence: true
  has_many :notifications, dependent: :destroy
  has_many :chats, dependent: :nullify
  has_many :ratings, dependent: :destroy

  validate :requester_is_not_post_owner
  validate :post_is_available, on: :create

  enum :estado, {
    pending: "Pendiente", accepted: "Aceptada", rejected: "Rechazada",
    completed: "Completada", cancelled: "Cancelada"
  }

  scope :active, -> { where(estado: [ estados[:pending], estados[:accepted] ]) }

  ESTADOS_FINALIZADOS = %w[completed cancelled rejected].freeze

  before_save :registrar_cierre, if: :will_save_change_to_estado?

  scope :finalizadas, -> { where(estado: ESTADOS_FINALIZADOS) }

  scope :historial_de, ->(user) {
    finalizadas
      .where(
        "requests.id_requester = :id OR requests.post_id IN (SELECT id FROM posts WHERE user_id = :id)",
        id: user.id
      )
      .includes({ post: :user }, :solicitante, :ratings)
      .order(Arel.sql("COALESCE(requests.finalized_at, requests.updated_at) DESC, requests.id DESC"))
  }

  after_create_commit :notificacion

  def solicitado
    post.user
  end

  def conversation
    Chat.between(solicitante, solicitado)
  end

  def prestamo?
    post.modalidad == "prestamo"
  end

  def intercambio?
    post.modalidad == "intercambio"
  end

  def confirmed_by?(user)
    return !!confirmed_by_solicitante if user == solicitante
    return !!confirmed_by_solicitado if user == solicitado

    false
  end

  def finalizada?
    ESTADOS_FINALIZADOS.include?(estado)
  end

  def fecha_cierre
    finalized_at || updated_at
  end

  def contraparte_de(user)
    user == solicitante ? solicitado : solicitante
  end

  def calificacion_de(user)
    ratings.find { |r| r.rater_id == user.id }
  end

  def estado_final_label
    case estado
    when "completed" then "Completada"
    when "cancelled" then "Cancelada"
    when "rejected" then "Rechazada"
    end
  end

  def can_cancel?(user)
    return false unless [ solicitante, solicitado ].include?(user)

    (pending? && user == solicitante) || accepted?
  end

  def cancel!(user)
    raise ArgumentError, "No tienes permiso para cancelar esta solicitud" unless can_cancel?(user)

    transaction do
      update!(estado: :cancelled)
      post.update!(estado: "Disponible") unless post.requests.active.exists?
      notifications.create!(user: solicitante, read: false)
    end
  end

  def accept!
    return unless pending?

    transaction do
      update!(estado: :accepted)
      post.update!(estado: prestamo? ? "Prestado" : "En proceso de intercambio")
      Chat.find_or_create_between!(solicitante, solicitado)
    end
  end

  def reject!
    return unless pending?

    transaction do
      update!(estado: :rejected)
      post.update!(estado: "Disponible") unless post.requests.active.exists?
      notifications.destroy_all
    end
  end

  def confirm!(user)
    raise ArgumentError, "No tienes permiso para confirmar esta solicitud" unless [ solicitante,
                                                                                    solicitado ].include?(user)
    return unless accepted?

    transaction do
      if user == solicitante
        update!(confirmed_by_solicitante: true)
      else
        update!(confirmed_by_solicitado: true)
      end

      if confirmed_by_solicitante? && confirmed_by_solicitado?
        intercambio? ? complete_intercambio! : complete_prestamo!
      else
        notify_pending_confirmation_to_counterpart(user)
      end
    end
  end

  private

    def requester_is_not_post_owner
      return unless solicitante && post && solicitante == post.user

      errors.add(:base, "No puedes solicitar tu propia publicación")
    end

  def post_is_available
    return unless post && post.estado != "Disponible"

    errors.add(:base, "Esta publicación ya no está disponible")
  end

  def complete_intercambio!
    update!(estado: :completed)
    post.update!(estado: "No Disponible")
    notifications.create!(user: solicitante, read: false)
    notifications.create!(user: solicitado, read: false)
  end

  def complete_prestamo!
    update!(estado: :completed)
    post.update!(estado: "Prestado")
    notifications.create!(user: solicitante, read: false)
    notifications.create!(user: solicitado, read: false)
  end

  def notify_pending_confirmation_to_counterpart(user)
    counterpart = (user == solicitante ? solicitado : solicitante)
    notifications.create!(user: counterpart, read: false)
  end

  def notificacion
    notifications.create!(user: solicitado, read: false)
    post.update!(estado: "Solicitado")
  end

  def registrar_cierre
    self.finalized_at = finalizada? ? (finalized_at || Time.current) : nil
  end
end
