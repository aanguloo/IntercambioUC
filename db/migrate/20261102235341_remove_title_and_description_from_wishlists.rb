class RemoveTitleAndDescriptionFromWishlists < ActiveRecord::Migration[8.1]
  def change
    remove_column :wishlists, :title, :string, null: false
    remove_column :wishlists, :description, :text
  end
end
