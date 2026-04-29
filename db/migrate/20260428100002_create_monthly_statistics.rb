# filepath: db/migrate/20260428100002_create_monthly_statistics.rb
class CreateMonthlyStatistics < ActiveRecord::Migration[8.1]
  def change
    create_table :monthly_statistics do |t|
      t.integer :month, null: false  # Format: YYYYMM
      t.string :subject, null: false
      t.integer :average_high, null: false
      t.integer :average_low, null: false
      t.integer :result_count, null: false

      t.timestamps
    end

    add_index :monthly_statistics, [:month, :subject], unique: true
    add_index :monthly_statistics, :month
  end
end