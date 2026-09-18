class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :name
      t.float :average_rating
      t.string :status, default: "activo"
      t.datetime :registration_date

      t.timestamps
    end
  end
end
