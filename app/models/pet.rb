class Pet < ApplicationRecord
  belongs_to :owner, class_name: "User"
  has_many :appointments, dependent: :destroy
  has_many :medical_records, dependent: :destroy
  has_many :exams, through: :medical_records

  validates :name, presence: true
  validates :species, presence: true
end
