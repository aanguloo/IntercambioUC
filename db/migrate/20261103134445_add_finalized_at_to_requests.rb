class AddFinalizedAtToRequests < ActiveRecord::Migration[8.1]
  def change
    add_column :requests, :finalized_at, :datetime
    add_index :requests, :finalized_at
    add_index :requests, :id_solicitante
    add_index :requests, :id_solicitado

    reversible do |dir|
      dir.up do
        execute <<~SQL
          UPDATE requests
          SET finalized_at = updated_at
          WHERE estado IN ('finalizado', 'cancelado') AND finalized_at IS NULL
        SQL
      end
    end
  end
end
