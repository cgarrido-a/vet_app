class Users::RegistrationsController < Devise::RegistrationsController
  before_action :configure_sign_up_params, only: [:create]

  protected

  def configure_sign_up_params
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :phone, :role])
  end

  def after_sign_up_path_for(resource)
    if resource.veterinarian?
      veterinarians_dashboard_path
    else
      owners_dashboard_path
    end
  end
end
