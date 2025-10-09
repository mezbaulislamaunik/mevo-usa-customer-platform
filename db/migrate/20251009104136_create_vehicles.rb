class CreateVehicles < ActiveRecord::Migration[8.0]
  def change
    create_table :vehicles, id: :uuid do |t|
      t.string :vin
      t.integer :year
      t.date :make_date
      t.string :model
      t.integer :trim_level
      t.bigint :purchase_price
      t.date :purchase_date
      t.string :purchase_channel
      t.bigint :purchase_mileage
      t.bigint :current_mileage
      t.bigint :average_monthly_mileage
      t.integer :condition_rating
      t.float :expected_rpu
      t.integer :company_gross_margin
      t.bigint :principle_balance
      t.bigint :monthly_payment
      t.date :maturity_date
      t.date :sale_date
      t.bigint :sale_price
      t.string :sale_channel
      t.date :planned_turn_back_date
      t.bigint :financing_amort_rate
      t.bigint :fleet_acquisition_cost
      t.bigint :disposal_cost
      t.integer :booked_depr_rate
      t.bigint :gain_loss_on_sales
      t.bigint :repair_cost
      t.bigint :maintenance_cost
      t.bigint :interest_expense
      t.bigint :total_fleet_cost
      t.date :created_date
      t.uuid :user_id, null: false
      t.date :updated_date

      t.timestamps
    end

    add_index :vehicles, :user_id
    add_index :vehicles, :vin, unique: true
    add_foreign_key :vehicles, :users, column: :user_id
  end
end
