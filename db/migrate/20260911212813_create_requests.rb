class CreateRequests < ActiveRecord::Migration[8.1]
  def change
    create_table :requests do |t|
      t.integer :id_solicitante
      t.integer :id_solicitado
      t.integer :id_publicacion
      t.text :mensaje
      t.string :estado

      t.timestamps
    end
  end
end
