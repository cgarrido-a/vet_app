class Exam < ApplicationRecord
  belongs_to :medical_record

  validates :exam_type, presence: true
  validates :exam_date, presence: true
end
