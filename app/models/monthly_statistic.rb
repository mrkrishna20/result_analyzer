# filepath: app/models/monthly_statistic.rb
class MonthlyStatistic < ApplicationRecord
  validates :month, presence: true, uniqueness: true
  validates :subject, presence: true
  validates :average_high, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :average_low, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :result_count, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  scope :for_month, ->(month) { where(month: month) }
  scope :for_subject, ->(subject) { where(subject: subject) }
end