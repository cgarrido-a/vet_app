class AvailableSlot < ApplicationRecord
  belongs_to :veterinarian, class_name: "User"

  validates :day_of_week, presence: true
  validates :start_time, presence: true
  validates :end_time, presence: true

  # Days of week: 0 = Sunday, 1 = Monday, etc.
  enum :day_of_week, {
    sunday: 0,
    monday: 1,
    tuesday: 2,
    wednesday: 3,
    thursday: 4,
    friday: 5,
    saturday: 6
  }
end
