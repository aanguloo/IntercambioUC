class Notification < ApplicationRecord
  belongs_to :user
  belongs_to :request, optional: true
  belongs_to :report, optional: true

  enum :kind, {
    solicitud: "solicitud", confirmacion_pendiente: "confirmacion_pendiente",
    completada: "completada", cancelada: "cancelada", usuario: "Usuario", publicación: "Publicación", mensaje: "Mensaje"
  }


  validate :request_or_report_present
  validates :user, uniqueness: { scope: [ :request_id, :report_id, :kind ] }

  def texto
    case kind
    when "confirmacion_pendiente"
      "#{contraparte.name} confirmó #{request.prestamo? ? 'la devolución del préstamo' : 'el intercambio'} " \
      "de #{request.post.titulo}. Falta tu confirmación."
    when "completada"
      "#{request.prestamo? ? 'El préstamo' : 'El intercambio'} de #{request.post.titulo} se completó. " \
      "¡Ya puedes calificar al otro usuario!"
    when "cancelada"
      "#{contraparte.name} canceló #{request.prestamo? ? 'el préstamo' : 'el intercambio'} " \
      "de #{request.post.titulo}."
    else
      "#{request.solicitante.name} te ha enviado una solicitud de #{request.prestamo? ? 'préstamo' : 'intercambio'} " \
      "para #{request.post.titulo}. Mensaje: #{request.mensaje}"
    end
  end

  def contraparte
    user == request.solicitante ? request.solicitado : request.solicitante
  end


  scope :unread, -> { where(read: false) }
  scope :recent, -> { order(created_at: :desc) }

  def mark_as_read!
    update!(read: true)
  end

  private

    def request_or_report_present
      return if request.present? || report.present?
      errors.add(:request, :required)
      errors.add(:base, "Debe estar asociado a una solicitud o un reporte")
    end
end
