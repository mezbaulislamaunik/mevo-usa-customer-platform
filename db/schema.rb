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

ActiveRecord::Schema[8.0].define(version: 2025_10_09_104136) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_admin_comments", force: :cascade do |t|
    t.string "namespace"
    t.text "body"
    t.string "resource_type"
    t.bigint "resource_id"
    t.string "author_type"
    t.bigint "author_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["author_type", "author_id"], name: "index_active_admin_comments_on_author"
    t.index ["namespace"], name: "index_active_admin_comments_on_namespace"
    t.index ["resource_type", "resource_id"], name: "index_active_admin_comments_on_resource"
  end

  create_table "admin_users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_admin_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_admin_users_on_reset_password_token", unique: true
  end

  create_table "client_infos", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "client_name", null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["client_name"], name: "index_client_infos_on_client_name"
  end

  create_table "roles", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "role"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "name", null: false
    t.string "email", null: false
    t.string "username", null: false
    t.string "password"
    t.uuid "client_id", null: false
    t.uuid "role_id", null: false
    t.boolean "is_active", default: true, null: false
    t.boolean "is_mevo_user", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["client_id"], name: "index_users_on_client_id"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["role_id"], name: "index_users_on_role_id"
    t.index ["username"], name: "index_users_on_username", unique: true
  end

  create_table "vehicles", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "vin"
    t.integer "year"
    t.date "make_date"
    t.string "model"
    t.integer "trim_level"
    t.bigint "purchase_price"
    t.date "purchase_date"
    t.string "purchase_channel"
    t.bigint "purchase_mileage"
    t.bigint "current_mileage"
    t.bigint "average_monthly_mileage"
    t.integer "condition_rating"
    t.float "expected_rpu"
    t.integer "company_gross_margin"
    t.bigint "principle_balance"
    t.bigint "monthly_payment"
    t.date "maturity_date"
    t.date "sale_date"
    t.bigint "sale_price"
    t.string "sale_channel"
    t.date "planned_turn_back_date"
    t.bigint "financing_amort_rate"
    t.bigint "fleet_acquisition_cost"
    t.bigint "disposal_cost"
    t.integer "booked_depr_rate"
    t.bigint "gain_loss_on_sales"
    t.bigint "repair_cost"
    t.bigint "maintenance_cost"
    t.bigint "interest_expense"
    t.bigint "total_fleet_cost"
    t.date "created_date"
    t.uuid "user_id", null: false
    t.date "updated_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_vehicles_on_user_id"
    t.index ["vin"], name: "index_vehicles_on_vin", unique: true
  end

  add_foreign_key "users", "client_infos", column: "client_id"
  add_foreign_key "users", "roles"
  add_foreign_key "vehicles", "users"
end
