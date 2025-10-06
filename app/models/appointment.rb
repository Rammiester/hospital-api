class Appointment < ApplicationRecord
  # Enums - Rails 7+ syntax
  enum :status, { pending: 0, confirmed: 1, rejected: 2, completed: 3, cancelled: 4 }

  # Associations
  belongs_to :patient, class_name: "User"
  belongs_to :doctor, class_name: "User"
  belongs_to :hospital

  # Validations
  validates :appointment_date, presence: true
  validates :status, presence: true
  validate :appointment_date_must_be_future, on: :create
  validate :doctor_must_work_at_hospital
  validate :patient_must_be_patient_role
  validate :doctor_must_be_doctor_role

  # Scopes
  scope :upcoming, -> { where("appointment_date > ?", Time.current) }
  scope :past, -> { where("appointment_date <= ?", Time.current) }

  def can_be_rejected?
    pending? && hours_until_appointment >= 4
  end

  def hours_until_appointment
    ((appointment_date - Time.current) / 1.hour).to_f
  end

  private

  def appointment_date_must_be_future
    return unless appointment_date.present?
    errors.add(:appointment_date, "must be in the future") if appointment_date <= Time.current
  end

  def doctor_must_work_at_hospital
    return unless doctor && hospital
    unless doctor.hospitals.include?(hospital)
      errors.add(:doctor, "must work at the selected hospital")
    end
  end

  def patient_must_be_patient_role
    errors.add(:patient, "must have patient role") unless patient&.patient?
  end

  def doctor_must_be_doctor_role
    errors.add(:doctor, "must have doctor role") unless doctor&.doctor?
  end
end
