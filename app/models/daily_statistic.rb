# filepath: app/models/daily_statistic.rb
class DailyStatistic < ApplicationRecord
  validates :date, presence: true, uniqueness: { scope: :subject }
  validates :subject, presence: true
  validates :daily_low, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :daily_high, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :result_count, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  scope :for_date, ->(date) { where(date: date) }
  scope :for_subject, ->(subject) { where(subject: subject) }
end