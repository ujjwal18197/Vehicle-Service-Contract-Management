class Vehicle < ApplicationRecord
  belongs_to :customer
  has_many :service_contracts, dependent: :restrict_with_error

  validates :vin, presence: true, uniqueness: true, format: { with: /\A[a-zA-Z0-9]{17}\z/ }

  validates :year, inclusion: { in: 1900..Date.today.year }

  validates :mileage, numericality: { greater_than_or_equal_to: 0 }


  def description
    "#{year}-#{make}-#{model}"
  end

  def age
    Date.today.year - year
  end
end
