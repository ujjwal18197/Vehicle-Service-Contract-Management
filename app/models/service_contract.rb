class ServiceContract < ApplicationRecord
  belongs_to :customer
  belongs_to :vehicle

  COVERAGE_TYPES =  ['basic', 'standard', 'premium']

  DURATION = [12,24,36,48,60]

  validates :coverage_type, inclusion: { in: COVERAGE_TYPES }
  validates :coverage_duration_months, inclusion: { in: DURATION }
  validates :deductible_amount, numericality: { greater_than_or_equal_to: 0 }
  validates :monthly_payment, numericality: { greater_than: 0 }

  validates :start_date, comparision: {
    greater_than_or_equal_to: Date.today
  }

  validate :vehicle_belongs_to_customer

  before_validation :generate_contract_number
  before_save :calculate_end_date

  scope :active, -> { where("end_date >= ?", Date.today) }
  scope :expired, -> { where("end_date < ?", Date.today) }
  scope :for_cutomer, ->(id) { where(customer_id: id) }
  scope :by_coverage_type, ->(type) { where(coverage_type: type) }
  scope :recent, -> (order(created_at: :desc))

  def active?
    end_date >= Date.today
  end

  def days_remaining
    (end_date - Date.today).to_i
  end

  def total_cost
    coverage_duration_months * monthly_payment
  end

  private

  def calculate_end_date
    self.end_date = start_date + coverage_duration_months.months
  end

  def generate_contract_number
    self.contract_number = "SC-#{Date.today.strftime('%Y%m%d')}-#{SecureRandom.hex(2).upcase}"
  end

  def vehicle_belongs_to_customer
    if vehicle.customer_id != customer_id
      errors.add(:vehicle, 'does not belong to customer')
    end
  end
end
