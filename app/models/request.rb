class Request < ApplicationRecord
    belongs_to :solicitante, class_name: "User", foreign_key: "id_requester"
    belongs_to :post
    validates :mensaje, presence: true
    has_many :notifications, dependent: :destroy
    has_one :chat, dependent: :destroy
    has_many :ratings, dependent: :destroy
    enum :estado, { pending: "Pendiente", accepted: "Aceptada", rejected: "Rechazada", completed: "Completada" }

    after_create_commit :notificacion

    def solicitado
      post.user
    end

    def accept!
      update!(estado: :accepted)
        post.update!(estado: "En proceso de intercambio")
        create_chat!(user_one: solicitante, user_two: solicitado)
    end

    def reject!
      update!(estado: :rejected)
        notifications.destroy_all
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
          complete_exchange!
        else
          notify_pending_confirmation_to_counterpart(user)
        end
      end
    end


    private

      def complete_exchange!
        update!(estado: :completed)
          post.update!(estado: "No Disponible")

          notificacions.create!(user: solicitante, read: false, message: "Intercambio completado con éxito.")
          notificacions.create!(user: solicitado, read: false, message: "Intercambio completado con éxito.")
      end

      def notify_pending_confirmation_to_counterpart(user)
        counterpart = (confirmed_by_user == solicitante ? solicitado : solicitante)
        notificacions.create!(user: counterpart, read: false, message: "El otro usuario ha confirmado la solicitud. Por favor, confirma para completar el intercambio.")

      def notificacion
        notifications.create!(user: solicitado, read: false)
          post.update!(estado: "Solicitado")
      end
end
