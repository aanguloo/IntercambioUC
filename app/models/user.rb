class User < ApplicationRecord
    has_one :credential, dependent: :destroy
    validates :name, :status, :average_rating, presence: true
    validates :status, inclusion: { in: %w[activo suspendido] }
    validates :average_rating, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }
    has_many :posts, dependent: :destroy
    has_many :requests_solicitante, class_name: "Request", foreign_key: "id_solicitante", dependent: :destroy
    has_many :notifications, dependent: :destroy
    
end
