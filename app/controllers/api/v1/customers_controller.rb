class Api::V1::CustomersController < ApplicationController
  before_action :set_customer, only: [:show, :update, :destroy]

  def index
    render json: { customers: Customer.all }, status: 200
  end

  def show
    render json: { customer: @customer }, status: 200
  end

  def create
    customer = Customer.new(customer_params)
    if customer.save
      render json: { customer: customer }, status: 201
    else
      render json: { error: customer.errors.full_messages.to_sentence }, status: 422
    end
  end

  def update
    if @customer.update(customer_params)
      render json: { customer: @customer }, status: 200
    else
      render json: { error: @customer.errors.full_messages.to_sentence }, status: 422
    end
  end

  def destroy
    if @customer.vehicles.exists?
      render json: { error: "Can't delete customer with vehicles" }, status: 422
    else
      @customer.destroy
      render json: { message: "Customer Deleted Succesfully" }, status: 200
    end
  end

  private

  def customer_params
    params.require(:customer).permit(:first_name, :last_name, :email, :phone, :date_of_birth, :address, :city, :state, :zip_code)
  end

  def set_customer
    @customer = Customer.find_by(id: params[:id])

    render json: {error: "Customer not found"}, status: 404 if @customer.nil?
  end
end
