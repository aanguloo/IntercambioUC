class ChangeDefaultsOnUsers < ActiveRecord::Migration[8.1]
  def change
    change_column_default :users, :average_rating, from: nil, to: 0.0
    change_column_default :users, :status, from: nil, to: "activo"
  end
end