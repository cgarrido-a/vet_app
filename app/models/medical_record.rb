class MedicalRecord < ApplicationRecord
  belongs_to :pet
  belongs_to :veterinarian, class_name: "User"
  has_many :exams, dependent: :destroy

  validates :visit_date, presence: true
  validates :diagnosis, presence: true

  scope :recent, -> { order(visit_date: :desc) }
end
