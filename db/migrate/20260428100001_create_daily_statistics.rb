# filepath: db/migrate/20260428100001_create_daily_statistics.rb
class CreateDailyStatistics < ActiveRecord::Migration[8.1]
  def change
    create_table :daily_statistics do |t|
      t.date :date, null: false
      t.string :subject, null: false
      t.integer :daily_low, null: false
      t.integer :daily_high, null: false
      t.integer :result_count, null: false

      t.timestamps
    end

    add_index :daily_statistics, [:date, :subject], unique: true
    add_index :daily_statistics, :date
  end
end