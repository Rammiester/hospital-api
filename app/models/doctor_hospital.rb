class DoctorHospital < ApplicationRecord
  belongs_to :doctor, class_name: "User"
  belongs_to :hospital

  validates :doctor_id, uniqueness: { scope: :hospital_id }
  validate :doctor_must_be_doctor_role

  private

  def doctor_must_be_doctor_role
    errors.add(:doctor, "must have doctor role") unless doctor&.doctor?
  end
end
