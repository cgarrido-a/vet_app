class AppointmentsController < ApplicationController
  skip_before_action :authenticate_user!, only: [ :new, :create, :available_slots, :find_owner ]

  def new
    @appointment = Appointment.new
    @veterinarians = User.where(role: :veterinarian)
    @pets = current_user&.pets || []
  end

  def create
    if user_signed_in?
      # User is logged in, use their pets
      @appointment = Appointment.new(appointment_params)
      @appointment.status = :pending

      if @appointment.save
        flash[:notice] = "Appointment booked successfully! We'll confirm it soon."
        redirect_to owners_dashboard_path
        return
      end
    else
      # Handle guest booking with owner and pet creation
      owner = find_or_create_owner
      pet = find_or_create_pet(owner)

      @appointment = Appointment.new(
        pet: pet,
        veterinarian_id: params[:appointment][:veterinarian_id],
        scheduled_at: params[:appointment][:scheduled_at],
        notes: params[:appointment][:notes],
        status: :pending
      )

      if @appointment.save
        flash[:notice] = "Appointment booked successfully! We'll contact you to confirm details."
        redirect_to root_path
        return
      end
    end

    # If we get here, something went wrong
    @veterinarians = User.where(role: :veterinarian)
    @pets = current_user&.pets || []
    render :new, status: :unprocessable_entity
  end

  def find_owner
    user = User.find_by(rut: params[:rut])

    if user
      render json: {
        found: true,
        name: user.name,
        email: user.email,
        phone: user.phone
      }
    else
      render json: { found: false }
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

  def find_or_create_owner
    rut = params[:owner][:rut]
    owner = User.find_by(rut: rut) if rut.present?

    return owner if owner

    # Create new owner with a temporary password
    User.create!(
      rut: params[:owner][:rut],
      name: params[:owner][:name],
      email: params[:owner][:email],
      phone: params[:owner][:phone],
      password: SecureRandom.hex(10),
      role: :owner
    )
  end

  def find_or_create_pet(owner)
    # For simplicity, always create a new pet for guest bookings
    # You could add logic to find existing pets by name if needed
    Pet.create!(
      name: params[:pet][:name],
      species: params[:pet][:species],
      breed: params[:pet][:breed],
      birth_date: params[:pet][:birth_date],
      weight: params[:pet][:weight],
      owner: owner
    )
  end

  def appointment_params
    params.require(:appointment).permit(:pet_id, :veterinarian_id, :scheduled_at, :notes)
  end
end
