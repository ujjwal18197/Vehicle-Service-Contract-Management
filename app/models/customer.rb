class Customer < ApplicationRecord
  has_many :vehicles, dependent: :destroy
  has_many :service_contracts, dependent: :destroy

  validates :first_name, :last_name, presence: true

  validates :email, uniqueness: true, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :phone, format: { with: /\A\d{10}\z/ }
  validates :state, format: { with: /\A[A-Z]{2}\z/ }
  validates :zip_code, format: { with: /\A\d{5}\z/ }

  validate :must_be_greater

  private

  def full_name
    "#{first_name} #{last_name}"
  end

  def age
    today = Date.today

    today.year - date_of_birth.year - (today.month < date_of_birth.month || (today.month == date_of_birth.month && today.day < date_of_birth.day) ? 1 : 0)
  end

  def must_be_greater
    errors.add(:age, "must be grater than 18") if age <= 18
  end
end
