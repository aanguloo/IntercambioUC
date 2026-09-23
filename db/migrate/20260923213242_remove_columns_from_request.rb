class RemoveColumnsFromRequest < ActiveRecord::Migration[8.1]
  def change
    remove_column :requests, :id_solicitante, :integer
    remove_column :requests, :id_solicitado, :integer
    remove_column :requests, :id_publicacion, :integer
  end
end
