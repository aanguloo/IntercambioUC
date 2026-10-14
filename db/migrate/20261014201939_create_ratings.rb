class CreateRatings < ActiveRecord::Migration[8.1]
  def change
    create_table :ratings do |t|
      t.references :request, null: false, foreign_key: true
      t.references :rater, null: false, foreign_key: { to_table: :users }
      t.references :rated, null: false, foreign_key: { to_table: :users }
      t.integer :score
      t.text :comment

      t.timestamps
    end
  end
end
