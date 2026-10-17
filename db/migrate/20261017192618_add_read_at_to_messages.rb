class AddReadAtToMessages < ActiveRecord::Migration[8.1]
  def change
    add_column :messages, :read_at, :datetime
    add_index :messages, [ :reciever_id, :read_at ]
  end
end
