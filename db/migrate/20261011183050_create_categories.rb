class CreateCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :categories do |t|
      t.text :name

      t.timestamps
    end
  end
end
