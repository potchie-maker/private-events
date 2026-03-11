class Event < ApplicationRecord
  has_many :attendances, dependent: :destroy
  has_many :attendees, through: :attendance
  belongs_to :creator, class_name: "User"
end
