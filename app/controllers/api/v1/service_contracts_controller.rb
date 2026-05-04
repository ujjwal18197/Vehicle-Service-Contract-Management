class Api::V1::ServiceContractsController < ApplicationController
  before_action :set_service_contract, only: [:show, :update, :destroy]

  def index
    service_contracts = ServiceContract.all

    service_contracts = service_contracts.for_customer(params[:customer_id]) if params[:customer_id].present?
    service_contracts = service_contracts.by_coverage_type(params[:coverage_type]) if params[:coverage_type].present?

    case params[:status]
    when 'active'
      service_contracts = service_contracts.active
    when 'expired'
      service_contracts = service_contracts.expired
    end

    render json: { service_contracts: service_contracts }, status: :ok
  end

  def show
    render json: { service_contract: @service_contract }, status: 200
  end

  def create
    service_contract = @customer.service_contracts.new(service_contract_params)
    if service_contract.save
      render json: { service_contract: service_contract }, status: 201
    else
      render json: { error: service_contract.errors.full_messages.to_sentence }, status: 422
    end
  end

  def update
    if @service_contract.update(service_contract_params)
      render json: { service_contract: @service_contract }, status: 200
    else
      render json: { error: @service_contract.errors.full_messages.to_sentence }, status: 422
    end
  end

  def destroy
    if @service_contract.destroy
      render json: { message: "service_contract Deleted Succesfully" }, status: 200
    end
  end

  def active
    service_contracts = ServiceContract.active

    render json: { service_contracts: service_contracts }, status: :ok
  end

  def expired
    service_contracts = ServiceContract.expired

    render json: { service_contracts: service_contracts }, status: :ok
  end

  private

  def service_contract_params
    params.require(:service_contract).permit(:customer_id, :vehicle_id, :contract_number, :coverage_type, :coverage_duration_months, :deductible_amount, :monthly_payment, :start_date, :end_date, :notes)
  end

  def set_service_contract
    @service_contract = @customer.service_contracts.find_by(id: params[:id])

    render json: {error: "service_contract not found"}, status: 404 if @service_contract.nil?
  end
end
