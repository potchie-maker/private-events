class Event < ApplicationRecord
  has_many :attendances, dependent: :destroy
  has_many :attendees, through: :attendances
  belongs_to :creator, class_name: "User"

  validates :title, presence: true
  validates :event_date, presence: true
  validates :location, presence: true

  scope :upcoming, -> { where("event_date > ?", DateTime.now) }
  scope :past, -> { where("event_date < ?", DateTime.now) }

  # def self.upcoming
  #   where("event_date > ?", DateTime.now)
  # end
  #
  # def self.past
  #   where("event_date < ?", DateTime.now)
  # end
end
