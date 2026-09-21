class Request < ApplicationRecord
    belongs_to :solicitante, class_name: "User", foreign_key: "id_requester"
    belongs_to :post
    validates :mensaje, presence: true
    has_many :notifications, dependent: :destroy

    after_create_commit :notificacion

    def solicitado
        post.user
    end

    private

    def notificacion
        Notification.create!(usuario_solicitado: 1, request: self, read: false) #Cambiar
    end
        
end
