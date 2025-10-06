Rails.application.routes.draw do
  # Authentication
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  # Hospitals
  resources :hospitals, only: [ :index, :show ] do
    member do
      get "doctors"
    end
  end

  # Appointments
  resources :appointments do
    member do
      patch "confirm"
      patch "reject"
    end
  end

  # Health check
  get "/health", to: proc { [ 200, {}, [ "OK" ] ] }
end
