class Request < ApplicationRecord
    belongs_to :solicitante, class_name: "User", foreign_key: "id_requester"
    belongs_to :post
    validates :mensaje, presence: true
    has_many :notifications, dependent: :destroy
    has_one :chat, dependent: :destroy

    enum :estado, { pending: "Pendiente", accepted: "Aceptada", rejected: "Rechazada" }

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

    after_create_commit :notificacion


    private

    def notificacion
        notifications.create!(user: solicitado, read: false) 
        post.update!(estado: "Solicitado")
    end
        
end
