class Notification < ApplicationRecord
  belongs_to :user
  belongs_to :request

  def texto
    "#{request.solicitante.name} te ha enviado una solicitud de intercambio. // Mensaje: #{request.mensaje}"
  end
  scope :unread, -> { where(read: false) }
  scope :recent, -> { order(created_at: :desc) }
end
