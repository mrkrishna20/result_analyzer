# filepath: db/migrate/20260428100000_create_test_results.rb
class CreateTestResults < ActiveRecord::Migration[8.1]
  def change
    create_table :test_results do |t|
      t.string :student_name, null: false
      t.string :subject, null: false
      t.integer :marks, null: false
      t.datetime :timestamp, null: false

      t.timestamps
    end

    add_index :test_results, :student_name
    add_index :test_results, :subject
    add_index :test_results, :timestamp
  end
end