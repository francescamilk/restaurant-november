class RestaurantsController < ApplicationController
  def index
    # fetch all restaurants
    @restaurants = Restaurant.all
  end

  def show
    # fetch restaurant by id
    id = params[:id]

    @restaurant = Restaurant.find(id)
  end
end
