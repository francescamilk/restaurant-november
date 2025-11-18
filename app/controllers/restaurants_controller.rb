class RestaurantsController < ApplicationController
  def index
    # fetch all restaurants
    @restaurants = Restaurant.all
  end
end
