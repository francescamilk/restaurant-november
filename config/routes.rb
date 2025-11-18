Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  # GET localhost:3000/restaurants
  get "restaurants", to: "restaurants#index"
end
