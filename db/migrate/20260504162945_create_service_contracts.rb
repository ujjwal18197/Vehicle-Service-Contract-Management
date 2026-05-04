class CreateServiceContracts < ActiveRecord::Migration[8.1]
  def change
    create_table :service_contracts do |t|
      t.references :customer, foreign_key: true
      t.references :vehicle, foreign_key: true
      t.string :contract_number
      t.string :coverage_type
      t.integer :coverage_duration_months
      t.decimal :deductible_amount, precision: 10, scale: 2
      t.decimal :monthly_payment, precision: 10, scale: 2
      t.date :start_date
      t.date :end_date
      t.text :notes
      t.timestamps
    end
  end
end
