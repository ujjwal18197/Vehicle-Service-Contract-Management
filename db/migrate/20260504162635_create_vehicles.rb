class CreateVehicles < ActiveRecord::Migration[8.1]
  def change
    create_table :vehicles do |t|
      t.references :customer, foreign_key: true
      t.string :vin
      t.integer :year
      t.string :make
      t.string :model
      t.integer :mileage, default: 0
      t.string :color
      t.date :purchase_date
      t.timestamps
    end
  end

  add_index :vehicles, :vin, unique: true
end
