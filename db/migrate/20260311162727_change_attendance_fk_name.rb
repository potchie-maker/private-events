class ChangeAttendanceFkName < ActiveRecord::Migration[8.1]
  def change
    change_table :attendances do |t|
      t.rename :attended_event_id, :event_id
    end
  end
end
