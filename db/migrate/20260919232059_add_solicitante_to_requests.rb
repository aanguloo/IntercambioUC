class AddSolicitanteToRequests < ActiveRecord::Migration[8.1]
  def change
    add_column :requests, :id_requester, :integer
    add_index :requests, :id_requester
  end
end
