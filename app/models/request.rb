class Request < ApplicationRecord
    belongs_to :solicitante, class_name: "User", foreign_key: "id_requester"
    belongs_to :post
    validates :mensaje, presence: true
    has_many :notifications, dependent: :destroy

    enum :estado, { pending: "Pendiente", accepted: "Aceptada", rejected: "Rechazada" }

    def accept!
        update!(estado: :accepted)
        post.update!(estado: "En proceso de intercambio")
        # Chat.create!(user_one: requester, user_two: solicitado)  # ajusta a tu esquema de Chat
    end

  def reject!
    update!(estado: :rejected)
    notifications.destroy_all
  end

    after_create_commit :notificacion

    def solicitado
        post.user
    end

    private

    def notificacion
        notifications.create!(user: solicitado, read: false) 
        post.update!(estado: "Solicitado")
    end
        
end
