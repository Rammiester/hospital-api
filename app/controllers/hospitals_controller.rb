class HospitalsController < ApplicationController
  skip_before_action :authenticate_user, only: [ :index, :show, :doctors ]

  def index
    hospitals = Hospital.all
    render json: hospitals.as_json(include: { doctors: { only: [ :id, :first_name, :last_name, :email ] } })
  end

  def show
    hospital = Hospital.find(params[:id])
    render json: hospital.as_json(include: { doctors: { only: [ :id, :first_name, :last_name, :email ] } })
  end

  def doctors
    hospital = Hospital.find(params[:id])
    doctors = hospital.doctors
    render json: doctors.as_json(only: [ :id, :first_name, :last_name, :email ])
  end
end
