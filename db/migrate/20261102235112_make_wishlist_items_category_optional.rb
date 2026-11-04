class MakeWishlistItemsCategoryOptional < ActiveRecord::Migration[8.1]
  def change
    change_column_null :wishlist_items, :category_id, true
  end
end
