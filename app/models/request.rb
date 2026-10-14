class Request < ApplicationRecord
    belongs_to :solicitante, class_name: "User", foreign_key: "id_requester"
    belongs_to :post
    validates :mensaje, presence: true
    has_many :notifications, dependent: :destroy
    has_one :chat, dependent: :destroy
    has_many :ratings, dependent: :destroy
    enum :estado, { pending: "Pendiente", accepted: "Aceptada", rejected: "Rechazada", completed: "Completada" }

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
      if user == solicitante
        update!(confirmed_by_solicitante: true)
      elsif user == solicitado
        update!(confirmed_by_solicitado: true)
      end
        complete_exchange! if confirmed_by_solicitante? && confirmed_by_solicitado?
    end

    after_create_commit :notificacion


    private

      def complete_exchange!
        update!(estado: :completed)
          post.update!(estado: "No Disponible")
      end

    def notificacion
      notifications.create!(user: solicitado, read: false)
        post.update!(estado: "Solicitado")
    end
end
