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

ActiveRecord::Schema[8.1].define(version: 2026_04_28_100002) do
  create_table "daily_statistics", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "daily_high", null: false
    t.integer "daily_low", null: false
    t.date "date", null: false
    t.integer "result_count", null: false
    t.string "subject", null: false
    t.datetime "updated_at", null: false
    t.index ["date", "subject"], name: "index_daily_statistics_on_date_and_subject", unique: true
    t.index ["date"], name: "index_daily_statistics_on_date"
  end

  create_table "monthly_statistics", force: :cascade do |t|
    t.integer "average_high", null: false
    t.integer "average_low", null: false
    t.datetime "created_at", null: false
    t.integer "month", null: false
    t.integer "result_count", null: false
    t.string "subject", null: false
    t.datetime "updated_at", null: false
    t.index ["month", "subject"], name: "index_monthly_statistics_on_month_and_subject", unique: true
    t.index ["month"], name: "index_monthly_statistics_on_month"
  end

  create_table "test_results", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "marks", null: false
    t.string "student_name", null: false
    t.string "subject", null: false
    t.datetime "timestamp", null: false
    t.datetime "updated_at", null: false
    t.index ["student_name"], name: "index_test_results_on_student_name"
    t.index ["subject"], name: "index_test_results_on_subject"
    t.index ["timestamp"], name: "index_test_results_on_timestamp"
  end
end
