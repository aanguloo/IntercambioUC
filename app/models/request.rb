class Request < ApplicationRecord
  belongs_to :solicitante, class_name: "User", foreign_key: "id_requester"
  belongs_to :post

  validates :mensaje, presence: true
  has_many :notifications, dependent: :destroy
  has_many :chats, dependent: :nullify
  has_many :ratings, dependent: :destroy

  enum :estado, { pending: "Pendiente", accepted: "Aceptada", rejected: "Rechazada", completed: "Completada" }
  scope :active, -> { where(estado: [ estados[:pending], estados[:accepted] ]) }

  validate :requester_is_not_post_owner
  validate :post_is_available, on: :create

  after_create_commit :notificacion

  def solicitado
    post.user
  end

  def estado_legible
    self.class.estados[estado]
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

  def accept!
    return unless pending?

    transaction do
      update!(estado: :accepted)
      post.update!(estado: prestamo? ? "No Disponible" : "En proceso de intercambio")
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
    notificar(solicitante, :completada)
    notificar(solicitado, :completada)
  end

  def complete_prestamo!
    update!(estado: :completed)
    post.update!(estado: "Disponible")
    notificar(solicitante, :completada)
    notificar(solicitado, :completada)
  end

  def notify_pending_confirmation_to_counterpart(user)
    counterpart = (user == solicitante ? solicitado : solicitante)
    notificar(counterpart, :confirmacion_pendiente)
  end

  def notificacion
    notificar(solicitado, :solicitud)
    post.update!(estado: "Solicitado")
  end

  def notificar(user, kind)
    notifications.create_with(read: false).find_or_create_by!(user: user, kind: kind)
  end
end
