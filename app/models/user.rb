class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :created_events, class_name: "Event", foreign_key: "creator_id", dependent: :destroy
  has_many :attendances, foreign_key: "attendee_id", dependent: :destroy
  has_many :attended_events, through: :attendances, source: :event

  has_many :sent_invites, class_name: "Invite", foreign_key: "invitor_id"
  has_many :recieved_invites, class_name: "Invite", foreign_key: "invitee_id"
  has_many :sent_events, through: :sent_invites, source: :event, dependent: :destroy
  has_many :recieved_events, through: :recieved_invites, source: :event, dependent: :destroy
end
