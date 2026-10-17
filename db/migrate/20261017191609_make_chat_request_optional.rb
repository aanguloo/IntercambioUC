class MakeChatRequestOptional < ActiveRecord::Migration[8.1]
  def change
    change_column_null :chats, :request_id, true
  end
end
