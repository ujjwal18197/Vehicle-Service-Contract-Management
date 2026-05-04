# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_05_04_162945) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "customers", force: :cascade do |t|
    t.text "address"
    t.string "city"
    t.datetime "created_at", null: false
    t.date "date_of_birth"
    t.string "email"
    t.string "first_name"
    t.string "last_name"
    t.string "phone"
    t.string "state"
    t.datetime "updated_at", null: false
    t.string "zip_code"
  end

  create_table "service_contracts", force: :cascade do |t|
    t.string "contract_number"
    t.integer "coverage_duration_months"
    t.string "coverage_type"
    t.datetime "created_at", null: false
    t.bigint "customer_id"
    t.decimal "deductible_amount", precision: 10, scale: 2
    t.date "end_date"
    t.decimal "monthly_payment", precision: 10, scale: 2
    t.text "notes"
    t.date "start_date"
    t.datetime "updated_at", null: false
    t.bigint "vehicle_id"
    t.index ["customer_id"], name: "index_service_contracts_on_customer_id"
    t.index ["vehicle_id"], name: "index_service_contracts_on_vehicle_id"
  end

  create_table "vehicles", force: :cascade do |t|
    t.string "color"
    t.datetime "created_at", null: false
    t.bigint "customer_id"
    t.string "make"
    t.integer "mileage", default: 0
    t.string "model"
    t.date "purchase_date"
    t.datetime "updated_at", null: false
    t.string "vin"
    t.integer "year"
    t.index ["customer_id"], name: "index_vehicles_on_customer_id"
  end

  add_foreign_key "service_contracts", "customers"
  add_foreign_key "service_contracts", "vehicles"
  add_foreign_key "vehicles", "customers"
end
