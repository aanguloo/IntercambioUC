class RemoveRegistrationDateFromUsers < ActiveRecord::Migration[8.1]
  def change
    remove_column :users, :registration_date, :datetime
  end
end
