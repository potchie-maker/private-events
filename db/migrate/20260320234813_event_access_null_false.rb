class EventAccessNullFalse < ActiveRecord::Migration[8.1]
  def change
    change_column_null :events, :access, false
  end
end
