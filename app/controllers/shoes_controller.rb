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

  def update
    shoe = Shoe.find(params[:id])

    shoe.update(
      brand: params[:brand] || shoe.brand,
      make: params[:make] || shoe.make,
      size: params[:size] || shoe.size
    )
  end

  def destroy
    shoe = Shoe.find(params[:id])

    shoe.destroy

    render json: { message: "Shoe Deleted..." }
  end
end
