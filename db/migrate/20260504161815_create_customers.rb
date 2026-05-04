class CreateCustomers < ActiveRecord::Migration[8.1]
  def change
    create_table :customers do |t|
      t.string :first_name
      t.string :last_name
      t.string :email
      t.string :phone
      t.date :date_of_birth
      t.text :address
      t.string :city
      t.string :state
      t.string :zip_code
      t.timestamps
    end
  end
end
