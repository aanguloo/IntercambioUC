class Post < ApplicationRecord
  # quitar optiona
  belongs_to :category
  belongs_to :user
  validates :titulo, presence: true
  validates :descripcion, presence: true
  validates :user_id, presence: true
  validates :modalidad, presence: true
  validates :category_id, presence: true
  # validates :fecha, presence: true, format: { with: /\A\d{4}-\d{2}-\d{2}\z/ }
  has_many :requests, class_name: "Request", foreign_key: "id_solicitante", dependent: :destroy
  has_many :notifications, through: :requests

  def self.ransackable_attributes(_auth_object = nil)
    %w[titulo descripcion category_id modalidad]
  end

  def self.ransackable_associations(_auth_object = nil)
    
    []
  end
end
