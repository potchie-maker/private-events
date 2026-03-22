class Invite < ApplicationRecord
  belongs_to :event
  belongs_to :invitor, class_name: "User"
  belongs_to :invitee, class_name: "User"

  validates :event, presence:true
  validates :invitor, presence:true
  validates :invitee, presence:true

  def accept!
    transaction do
      Attendance.create!(event: event, attendee: invitee)
      destroy!
    end
  end

  def decline!
    destroy!
  end
end
