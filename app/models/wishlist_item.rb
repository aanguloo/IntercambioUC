class WishlistItem < ApplicationRecord
  belongs_to :wishlist
  belongs_to :category, optional: true

  validates :name, presence: true
  validates :note, presence: true
end
