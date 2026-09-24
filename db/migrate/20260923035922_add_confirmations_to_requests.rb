class AddConfirmationsToRequests < ActiveRecord::Migration[8.1]
  def change
    add_column :requests, :confirmed_by_solicitante, :boolean
    add_column :requests, :confirmed_by_solicitado, :boolean
  end
end
