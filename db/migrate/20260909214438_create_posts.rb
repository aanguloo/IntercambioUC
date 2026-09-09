class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.string :titulo
      t.string :descripcion
      t.string :modalidad
      t.string :estado
      t.references :user, null: false, foreign_key: true
      t.string :categoria
      t.date :fecha

      t.timestamps
    end
  end
end
