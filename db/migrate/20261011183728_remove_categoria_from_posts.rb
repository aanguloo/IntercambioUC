class RemoveCategoriaFromPosts < ActiveRecord::Migration[8.1]
  def change
    remove_column :posts, :categoria, :string
  end
end
