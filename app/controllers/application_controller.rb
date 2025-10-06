class ApplicationController < ActionController::API
  include JsonWebToken

  before_action :authenticate_user

  private

  def authenticate_user
    header = request.headers["Authorization"]
    header = header.split(" ").last if header

    if header
      decoded = jwt_decode(header)
      if decoded[:error]
        render json: { error: "Invalid token" }, status: :unauthorized
      else
        @current_user = User.find_by(id: decoded[:user_id])
        render json: { error: "User not found" }, status: :unauthorized unless @current_user
      end
    else
      render json: { error: "Missing token" }, status: :unauthorized
    end
  end

  def authorize_admin!
    render json: { error: "Unauthorized" }, status: :forbidden unless @current_user.admin?
  end

  def authorize_doctor!
    render json: { error: "Unauthorized" }, status: :forbidden unless @current_user.doctor?
  end

  def authorize_patient!
    render json: { error: "Unauthorized" }, status: :forbidden unless @current_user.patient?
  end

  def authorize_doctor_or_admin!
    render json: { error: "Unauthorized" }, status: :forbidden unless @current_user.doctor? || @current_user.admin?
  end
end
