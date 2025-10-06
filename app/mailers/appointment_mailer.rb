class AppointmentMailer < ApplicationMailer
  default from: "noreply@hospitalmanagement.com"

  def appointment_confirmed(appointment)
    @appointment = appointment
    @patient = appointment.patient
    @doctor = appointment.doctor
    @hospital = appointment.hospital

    mail(
      to: @patient.email,
      subject: "✅ Appointment Confirmed - Hospital Management System"
    )
  end

  def appointment_rejected(appointment)
    @appointment = appointment
    @patient = appointment.patient
    @doctor = appointment.doctor
    @hospital = appointment.hospital

    mail(
      to: @patient.email,
      subject: "❌ Appointment Rejected - Hospital Management System"
    )
  end
end
