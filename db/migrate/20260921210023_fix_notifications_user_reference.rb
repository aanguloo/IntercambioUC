class FixNotificationsUserReference < ActiveRecord::Migration[8.1]
  def change
    remove_column :notifications, :usuario_solicitado, :integer if column_exists?(:notifications, :usuario_solicitado)

    add_reference :notifications, :user, null: true, foreign_key: true
  end
end
