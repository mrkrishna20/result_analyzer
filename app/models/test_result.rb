# filepath: app/models/test_result.rb
class TestResult < ApplicationRecord
  validates :student_name, presence: true
  validates :subject, presence: true
  validates :marks, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :timestamp, presence: true
end