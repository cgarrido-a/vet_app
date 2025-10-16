class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum :role, { owner: 0, veterinarian: 1 }

  # Associations
  has_many :pets, dependent: :destroy, foreign_key: :owner_id
  has_many :appointments, foreign_key: :veterinarian_id
  has_many :available_slots, foreign_key: :veterinarian_id, dependent: :destroy
  has_many :medical_records, foreign_key: :veterinarian_id

  # Validations
  validates :name, presence: true
  validates :role, presence: true
end
