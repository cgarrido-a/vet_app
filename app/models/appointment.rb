class Appointment < ApplicationRecord
  belongs_to :pet
  belongs_to :veterinarian, class_name: "User"

  enum :status, { pending: 0, confirmed: 1, completed: 2, cancelled: 3 }

  validates :scheduled_at, presence: true
  validates :status, presence: true

  scope :upcoming, -> { where("scheduled_at > ?", Time.current).order(scheduled_at: :asc) }
  scope :past, -> { where("scheduled_at <= ?", Time.current).order(scheduled_at: :desc) }
end
