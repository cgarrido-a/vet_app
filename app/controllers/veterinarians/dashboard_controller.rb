class Veterinarians::DashboardController < ApplicationController
  before_action :ensure_veterinarian

  def index
    @upcoming_appointments = current_user.appointments.upcoming.includes(:pet).limit(10)
    @today_appointments = current_user.appointments.where(
      "DATE(scheduled_at) = ?", Date.today
    ).includes(:pet).order(scheduled_at: :asc)
    @total_patients = Pet.joins(:appointments).where(appointments: { veterinarian_id: current_user.id }).distinct.count
  end

  private

  def ensure_veterinarian
    unless current_user.veterinarian?
      flash[:alert] = "Access denied. Veterinarians only."
      redirect_to root_path
    end
  end
end
