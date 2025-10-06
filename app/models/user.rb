class User < ApplicationRecord
  has_secure_password

  # Enums - Rails 7+ syntax
  enum :role, { admin: 0, doctor: 1, patient: 2 }

  # Associations
  has_many :doctor_hospitals, foreign_key: :doctor_id, dependent: :destroy
  has_many :hospitals, through: :doctor_hospitals
  has_many :appointments_as_patient, class_name: "Appointment", foreign_key: :patient_id
  has_many :appointments_as_doctor, class_name: "Appointment", foreign_key: :doctor_id

  # Validations
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :first_name, presence: true
  validates :last_name, presence: true
  validates :role, presence: true

  # Scopes
  scope :doctors, -> { where(role: :doctor) }
  scope :patients, -> { where(role: :patient) }

  def full_name
    "#{first_name} #{last_name}"
  end

  def appointments
    patient? ? appointments_as_patient : appointments_as_doctor
  end
end
