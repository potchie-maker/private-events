class Event < ApplicationRecord
  has_many :attendances, dependent: :destroy
  has_many :attendees, through: :attendances
  belongs_to :creator, class_name: "User"

  has_many :invites, dependent: :destroy
  has_many :invitors, through: :invites
  has_many :invitees, through: :invites

  validates :title, presence: true
  validates :event_date, presence: true
  validates :location, presence: true

  scope :upcoming, -> { where("event_date > ?", DateTime.now) }
  scope :past, -> { where("event_date < ?", DateTime.now) }

  enum :access, { public_access: 0, private_access: 1 }
end
