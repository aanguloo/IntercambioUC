class Notification < ApplicationRecord
  belongs_to :user
  belongs_to :request, optional: true
  belongs_to :report, optional: true

  def texto
    "#{request.solicitante.name} te ha enviado una solicitud de intercambio " \
    "para #{request.post.titulo}. Mensaje: #{request.mensaje}"
  end


  scope :unread, -> { where(read: false) }
  scope :recent, -> { order(created_at: :desc) }

  def mark_as_read!
    update!(read: true)
  end

  private

  def request_or_report_present
    return if request.present? || report.present?
    errors.add(:base, "Debe estar asociado a una solicitud o un reporte")
  end

end
