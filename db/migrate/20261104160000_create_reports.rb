class CreateReports < ActiveRecord::Migration[8.1]
  def change
    create_table :reports, if_not_exists: true do |t|
      t.references :reporter, null: false, foreign_key: { to_table: :users }
      t.references :reported_user, null: false, foreign_key: { to_table: :users }
      t.references :reportable, polymorphic: true
      t.integer :reason, null: false
      t.text :description, null: false
      t.text :reported_content
      t.integer :status, null: false, default: 0
      t.references :reviewed_by, foreign_key: { to_table: :users }
      t.datetime :reviewed_at
      t.timestamps
    end

    add_index :reports, :status, if_not_exists: true
    add_index :reports, %i[reporter_id reportable_type reportable_id], unique: true, name: "index_reports_on_reporter_and_reportable", if_not_exists: true
  end
end