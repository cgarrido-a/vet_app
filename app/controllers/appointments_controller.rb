class AppointmentsController < ApplicationController
  skip_before_action :authenticate_user!, only: [:new, :create]

  def new
    @appointment = Appointment.new
    @veterinarians = User.where(role: :veterinarian)
    @pets = current_user&.pets || []
  end

  def create
    @appointment = Appointment.new(appointment_params)
    @appointment.status = :pending

    if @appointment.save
      flash[:notice] = "Appointment booked successfully! We'll confirm it soon."
      if user_signed_in?
        redirect_to owners_dashboard_path
      else
        redirect_to root_path
      end
    else
      @veterinarians = User.where(role: :veterinarian)
      @pets = current_user&.pets || []
      render :new, status: :unprocessable_entity
    end
  end

  def available_slots
    veterinarian = User.find(params[:veterinarian_id])
    date = Date.parse(params[:date])

    # Get veterinarian's available slots for the day of week
    day_of_week = date.wday
    available_slots = veterinarian.available_slots.where(day_of_week: day_of_week)

    # Get existing appointments for that day
    existing_appointments = veterinarian.appointments.where(
      "DATE(scheduled_at) = ?", date
    ).pluck(:scheduled_at)

    # Generate available time slots
    slots = []
    available_slots.each do |slot|
      start_time = slot.start_time
      end_time = slot.end_time

      current_time = Time.zone.parse("#{date} #{start_time}")
      end_datetime = Time.zone.parse("#{date} #{end_time}")

      while current_time < end_datetime
        unless existing_appointments.include?(current_time)
          slots << { time: current_time, display: current_time.strftime("%I:%M %p") }
        end
        current_time += 30.minutes # 30-minute slots
      end
    end

    render json: slots
  end

  private

  def appointment_params
    params.require(:appointment).permit(:pet_id, :veterinarian_id, :scheduled_at, :notes)
  end
end
