class Api::V1::VehiclesController < ApplicationController
  before_action :set_vehicle, only: [:show, :update, :destroy]

  def index
    render json: { vehicles: Vehicle.all }, status: 200
  end

  def show
    render json: { vehicle: @vehicle }, status: 200
  end

  def create
    vehicle = Vehicle.new(vehicle_params)
    if vehicle.save
      render json: { vehicle: vehicle }, status: 201
    else
      render json: { error: vehicle.errors.full_messages.to_sentence }, status: 422
    end
  end

  def update
    if @vehicle.update(vehicle_params)
      render json: { vehicle: @vehicle }, status: 200
    else
      render json: { error: @vehicle.errors.full_messages.to_sentence }, status: 422
    end
  end

  def destroy
    if @vehicle.service_contracts.exists?
      render json: { error: "Can't delete vehicle with service contracts" }, status: 422
    else
      @vehicle.destroy
      render json: { message: "Vehicle Deleted Succesfully" }, status: 200
    end
  end

  private

  def vehicle_params
    params.require(:vehicle).permit(:customer_id, :vin, :year, :make, :model, :mileage, :color, :purchase_date)
  end

  def set_vehicle
    @vehicle = Vehicle.find_by(id: params[:id])

    render json: {error: "Vehicle not found"}, status: 404 if @vehicle.nil?
  end
end
