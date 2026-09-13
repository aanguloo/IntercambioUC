class Request < ApplicationRecord
    #belongs_to :usuario_solicitante, class_name: "User""
    #belongs_to :Publicacion
    validates :mensaje, presence: true
    has_many :notifications, dependent: :destroy

    after_create_commit :notificacion

    private

    def notificacion
        Notification.create!(usuario_solicitado: 1, request: self, read: false) #Cambiar
    end
        
end
