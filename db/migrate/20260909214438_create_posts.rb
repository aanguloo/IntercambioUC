class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.string :titulo
      t.string :descripcion
      t.string :modalidad
      t.string :estado
      t.references :user, null: true, foreign_key: true #cambiar a false cuando se implemente login
      t.string :categoria
      t.date :fecha, null: true #cambiar

      t.timestamps
    end
  end
end
