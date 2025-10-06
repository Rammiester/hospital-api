class Hospital < ApplicationRecord
  # Associations
  has_many :doctor_hospitals, dependent: :destroy
  has_many :doctors, through: :doctor_hospitals, source: :doctor
  has_many :appointments, dependent: :destroy

  # Validations
  validates :name, presence: true, uniqueness: true
  validates :address, presence: true
  validates :phone, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end
