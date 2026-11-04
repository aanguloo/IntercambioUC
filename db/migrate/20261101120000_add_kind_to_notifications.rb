class AddKindToNotifications < ActiveRecord::Migration[8.1]
  def up
    add_column :notifications, :kind, :string, null: false, default: "solicitud"

    # Las notificaciones antiguas no tienen tipo y se repetían por cada evento de la solicitud:
    # se conserva solo la más antigua por (request, user) antes de crear el índice único.
    execute <<~SQL
      DELETE FROM notifications n
      USING notifications older
      WHERE n.request_id = older.request_id
        AND n.user_id = older.user_id
        AND n.id > older.id
    SQL

    add_index :notifications, [ :request_id, :user_id, :kind ], unique: true
  end

  def down
    remove_index :notifications, [ :request_id, :user_id, :kind ]
    remove_column :notifications, :kind
  end
end
