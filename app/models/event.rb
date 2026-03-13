class Event < ApplicationRecord
  has_many :attendances, dependent: :destroy
  has_many :attendees, through: :attendances
  belongs_to :creator, class_name: "User"
end
