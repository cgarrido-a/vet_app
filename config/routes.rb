Rails.application.routes.draw do
  devise_for :users, controllers: {
    registrations: 'users/registrations',
    sessions: 'users/sessions'
  }

  # Public routes
  root "home#index"

  # Appointments
  resources :appointments, only: [:new, :create, :show]
  get 'available_slots/:veterinarian_id', to: 'appointments#available_slots', as: 'available_slots'

  # Veterinarian routes
  namespace :veterinarians do
    get 'dashboard', to: 'dashboard#index'
    resources :pets, only: [:index, :show]
    resources :appointments, only: [:index, :show, :update]
    resources :medical_records
    resources :exams
    resources :available_slots
  end

  # Owner routes
  namespace :owners do
    get 'dashboard', to: 'dashboard#index'
    resources :pets
    resources :appointments, only: [:index, :show]
    resources :medical_records, only: [:index, :show]
  end

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
