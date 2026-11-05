class Post < ApplicationRecord
  belongs_to :category, optional: true
  belongs_to :user
  validates :titulo, presence: true
  validates :descripcion, presence: true
  validates :user_id, presence: true
  validates :modalidad, presence: true
  has_many :requests, dependent: :destroy
  has_many :notifications, through: :requests
  has_many :images, dependent: :destroy
  has_many :reports, as: :reportable, dependent: :destroy

  accepts_nested_attributes_for :images, allow_destroy: true, reject_if: proc { |attrs|
 attrs["file"].blank? && attrs["id"].blank? }

  # "Prestado" se mantiene por publicaciones antiguas; los préstamos nuevos quedan "No Disponible"
  scope :en_catalogo, -> { where.not(estado: [ "No Disponible", "Prestado" ]).or(where(estado: nil)) }

  def self.ransackable_attributes(_auth_object = nil)
    %w[titulo descripcion category_id modalidad]
  end

  def self.ransackable_associations(_auth_object = nil)
    []
  end

  def reported_user
    user
  end

end
