class Wishlist < ApplicationRecord
  belongs_to :user
  has_many :wishlist_items, -> { order(:id) }, dependent: :destroy

  accepts_nested_attributes_for :wishlist_items,
                                allow_destroy: true,
                                reject_if: :all_blank

  validates :user_id, uniqueness: true
end
