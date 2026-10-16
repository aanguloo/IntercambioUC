class Image < ApplicationRecord
  belongs_to :post
  has_one_attached :file, dependent: :purge_later
  validates :file, presence: true

  #Crear resticciones de tamaño y tipo de archivo
  
end
