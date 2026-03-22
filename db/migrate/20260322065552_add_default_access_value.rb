class AddDefaultAccessValue < ActiveRecord::Migration[8.1]
  def change
    change_column_default :events, :access, from: nil, to: 0
  end
end
