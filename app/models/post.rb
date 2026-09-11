class Post < ApplicationRecord
  # quitar optional
  belongs_to :user, optional: true
  validates :titulo, presence: true
  validates :descripcion, presence: true
  validates :user_id, presence: true
  validates :modalidad, presence: true
  validates :categoria, presence: true
  #validates :fecha, presence: true, format: { with: /\A\d{4}-\d{2}-\d{2}\z/ }
end
