class AddUniqueIndexToRatings < ActiveRecord::Migration[8.1]
  def change
    add_index :ratings, [:request_id, :rater_id], unique: true
  end
end