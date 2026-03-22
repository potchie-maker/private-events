class AddAccessToEvent < ActiveRecord::Migration[8.1]
  def change
    add_column :events, :access, :integer
  end
end
