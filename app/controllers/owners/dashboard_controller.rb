class Owners::DashboardController < ApplicationController
  before_action :ensure_owner

  def index
    @pets = current_user.pets.includes(:appointments, :medical_records)
    @upcoming_appointments = Appointment.joins(:pet)
                                       .where(pets: { owner_id: current_user.id })
                                       .upcoming
                                       .includes(:pet, :veterinarian)
                                       .limit(5)
    @recent_medical_records = MedicalRecord.joins(:pet)
                                          .where(pets: { owner_id: current_user.id })
                                          .recent
                                          .includes(:pet, :veterinarian)
                                          .limit(5)
  end

  private

  def ensure_owner
    unless current_user.owner?
      flash[:alert] = "Access denied. Pet owners only."
      redirect_to root_path
    end
  end
end
