class CreateInvites < ActiveRecord::Migration[8.1]
  def change
    create_table :invites do |t|
      t.belongs_to :invitee, null: false, foreign_key: { to_table: :users }
      t.belongs_to :invitor, null: false, foreign_key: { to_table: :users }
      t.belongs_to :event, null: false, foreign_key: true

      t.timestamps
    end
  end
end
