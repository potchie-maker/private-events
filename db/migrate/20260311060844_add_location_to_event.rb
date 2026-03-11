class AddLocationToEvent < ActiveRecord::Migration[8.1]
  def change
    add_column :events, :location, :string, null: false
    change_column_null :events, :event_date, false
  end
end
