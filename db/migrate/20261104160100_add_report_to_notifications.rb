class AddReportToNotifications < ActiveRecord::Migration[8.1]
  def change
    change_column_null :notifications, :request_id, true
    add_reference :notifications, :report, foreign_key: true, if_not_exists: true
  end
end