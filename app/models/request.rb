class Request < ApplicationRecord
  belongs_to :solicitante, class_name: "User", foreign_key: "id_requester"
  belongs_to :post

  has_many :notifications, dependent: :destroy
  has_one :chat, dependent: :destroy
  has_many :ratings, dependent: :destroy

  validates :mensaje, presence: true

  enum :estado, { pending: "Pendiente", accepted: "Aceptada", rejected: "Rechazada", completed: "Completada" }

  after_create_commit :notificacion

  def solicitado
    post.user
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
      post.update!(estado: prestamo? ? "Prestado" : "En proceso de intercambio")
      create_chat!(user_one: solicitante, user_two: solicitado)
    end
  end

  def reject!
    return unless pending?

    transaction do
      update!(estado: :rejected)
      post.update!(estado: "Disponible")
      notifications.destroy_all
    end
  end

  def confirm!(user)
    raise ArgumentError, "No tienes permiso para confirmar esta solicitud" unless [solicitante, solicitado].include?(user)
    return unless accepted?

    transaction do
      if user == solicitante
        update!(confirmed_by_solicitante: true)
      elsif user == solicitado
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

  def complete_intercambio!
    update!(estado: :completed)
    post.update!(estado: "No Disponible")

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
end