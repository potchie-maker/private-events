class EventTitleNullFalse < ActiveRecord::Migration[8.1]
  def change
    change_column_null :events, :title, false
  end
end
