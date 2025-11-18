class RestaurantsController < ApplicationController
  before_action :set_restaurant, only: [ :show, :edit, :update, :destroy ]
  def index
    # fetch all restaurants
    @restaurants = Restaurant.all
  end

  def show
    # fetch restaurant by id
  end

  def new
    # instantiate an empty restaurant
    @restaurant = Restaurant.new
  end

  def create
    # create new restaurant with data from params
    restaurant = Restaurant.create(restaurant_params)

    redirect_to restaurant_path(restaurant)
  end

  def edit
    # fetch restaurant by id to display edit form
  end

  def update
    # fetch restaurant and update with form data
    @restaurant.update(restaurant_params)

    redirect_to restaurant_path(@restaurant)
  end

  def destroy
    # fetch restaurant to delete it
    @restaurant.destroy

    redirect_to restaurants_path, status: :see_other
  end

  private

  def set_restaurant
    id = params[:id]
    @restaurant = Restaurant.find(id)
  end

  def restaurant_params
    params.require(:restaurant).permit(:name, :address, :rating)
    # => { name: "Some place", rating: 5, ...}
  end
end
