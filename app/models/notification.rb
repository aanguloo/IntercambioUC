class Notification < ApplicationRecord
  belongs_to :user
  belongs_to :request, dependent: :destroy

  def texto
    "#{request.solicitante.name} te ha enviado una solicitud de intercambio " \
    "para #{request.post.titulo}. Mensaje: #{request.mensaje}"
  end

  scope :unread, -> { where(read: false) }
  scope :recent, -> { order(created_at: :desc) }

  def mark_as_read!
    update!(read: true)
  end
end
