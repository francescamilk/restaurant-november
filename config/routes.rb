Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  # GET  localhost:3000/restaurants/new
  # POST localhost:3000/restaurants
  get "restaurants/new", to: "restaurants#new", as: :new_restaurant
  post "restaurants",    to: "restaurants#create"

  # GET localhost:3000/restaurants
  get "restaurants", to: "restaurants#index"

  # GET localhost:3000/restaurants/2
  # GET localhost:3000/restaurants/4
  get "restaurants/:id", to: "restaurants#show", as: :restaurant

  # GET localhost:3000/restaurants/1/edit
  # PATCH localhost:3000/restaurants/1
  get "restaurants/:id/edit", to: "restaurants#edit", as: :edit_restaurant
  patch "restaurants/:id",    to: "restaurants#update"

  # DELETE localhost:3000/restaurants/1
  delete "restaurants/:id", to: "restaurants#destroy"
end
