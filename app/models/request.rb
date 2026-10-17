class Request < ApplicationRecord
  belongs_to :solicitante, class_name: "User", foreign_key: "id_requester"
    belongs_to :post
    validates :mensaje, presence: true
    has_many :notifications, dependent: :destroy
    has_one :chat, dependent: :destroy
    has_many :ratings, dependent: :destroy
    enum :estado, { pending: "Pendiente", accepted: "Aceptada", rejected: "Rechazada", completed: "Completada" }
    scope :active, -> { where(estado: [ estados[:pending], estados[:accepted] ]) }

    validate :requester_is_not_post_owner
    validate :post_is_available, on: :create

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
        post.update!(estado: "Disponible") unless post.requests.active.exists?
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

      def requester_is_not_post_owner
        return unless solicitante && post && solicitante == post.user

        errors.add(:base, "No puedes solicitar tu propia publicación")
      end

      def post_is_available
        return unless post && post.estado != "Disponible"

        errors.add(:base, "Esta publicación ya no está disponible")
      end

      def complete_exchange!
        update!(estado: :completed)
          post.update!(estado: "No Disponible")
      end

    def notificacion
      notifications.create!(user: solicitado, read: false)
        post.update!(estado: "Solicitado")
    end
end
