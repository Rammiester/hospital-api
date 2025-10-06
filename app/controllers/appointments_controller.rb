class AppointmentsController < ApplicationController
before_action :set_appointment, only: [ :show, :confirm, :reject ]
  def index
    appointments = @current_user.appointments.includes(:patient, :doctor, :hospital)

    appointments = appointments.where(status: params[:status]) if params[:status].present?
    appointments = appointments.upcoming if params[:upcoming] == "true"
    appointments = appointments.past if params[:past] == "true"

    render json: appointments.as_json(
      include: {
        patient: { only: [ :id, :first_name, :last_name, :email ] },
        doctor: { only: [ :id, :first_name, :last_name, :email ] },
        hospital: { only: [ :id, :name ] }
      }
    )
  end

  def show
    render json: @appointment.as_json(
      include: {
        patient: { only: [ :id, :first_name, :last_name, :email ] },
        doctor: { only: [ :id, :first_name, :last_name, :email ] },
        hospital: { only: [ :id, :name, :address ] }
      },
      methods: [ :can_be_rejected?, :hours_until_appointment ]
    )
  end

  def create
    authorize_patient!

    appointment = Appointment.new(appointment_params)
    appointment.patient = @current_user
    appointment.status = :pending

    if appointment.save
      render json: appointment, status: :created
    else
      render json: { errors: appointment.errors.full_messages }, status: :unprocessable_entity
    end
  end

 def confirm
  authorize_doctor_or_admin!

  unless @appointment.pending?
    return render json: { error: "Only pending appointments can be confirmed" }, status: :unprocessable_entity
  end

  # Check if changing hospital
  new_hospital_id = params[:hospital_id]

  if new_hospital_id.present? && new_hospital_id.to_i != @appointment.hospital_id
    new_hospital = Hospital.find(new_hospital_id)
    unless @appointment.doctor.hospitals.include?(new_hospital)
      return render json: { error: "Doctor does not work at this hospital" }, status: :unprocessable_entity
    end
    @appointment.hospital = new_hospital
  end

  @appointment.confirmed!

  # ✅ CORRECT METHOD NAME
  AppointmentMailer.appointment_confirmed(@appointment).deliver_later

  render json: {
    message: "Appointment confirmed",
    appointment: @appointment
  }, status: :ok
rescue => e
  render json: { error: e.message }, status: :unprocessable_entity
end

def reject
  authorize_doctor_or_admin!

  unless @appointment.pending?
    return render json: { error: "Only pending appointments can be rejected" }, status: :unprocessable_entity
  end

  unless @appointment.can_be_rejected?
    return render json: { error: "Cannot reject appointment less than 4 hours before start time" }, status: :unprocessable_entity
  end

  @appointment.rejected!

  # ✅ CORRECT METHOD NAME
  AppointmentMailer.appointment_rejected(@appointment).deliver_later

  render json: {
    message: "Appointment rejected",
    appointment: @appointment
  }, status: :ok
rescue => e
  render json: { error: e.message }, status: :unprocessable_entity
end

  private

  def set_appointment
    @appointment = Appointment.find(params[:id])

    # Check authorization
    unless @current_user.admin? ||
           @appointment.patient_id == @current_user.id ||
           @appointment.doctor_id == @current_user.id
      render json: { error: "Unauthorized" }, status: :forbidden
    end
  end

  def appointment_params
    params.require(:appointment).permit(:doctor_id, :hospital_id, :appointment_date, :notes)
  end
end
