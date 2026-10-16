class Image < ApplicationRecord
  belongs_to :post
  has_one_attached :file, dependent: :purge_later
  validates :file, presence: true

  tipos_validos = ["image/jpeg", "image/png"]

  validates :file, content_type: { in: tipos_validos, message: "Debe ser un archivo de imagen válido (JPEG, PNG)" }
  

end
