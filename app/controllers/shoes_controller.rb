class ShoesController < ApplicationController
  def index
    shoes = Shoe.all

    render json: shoes
  end

  def show
    shoe = Shoe.find(params[:id])

    render json: shoe
  end

  def create
    shoe = Shoe.create(
      brand: params[:brand],
      make: params[:make],
      size: params[:size]
    )

    render json: shoe
  end
end
