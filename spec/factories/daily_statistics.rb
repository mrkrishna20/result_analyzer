# filepath: spec/factories/daily_statistics.rb
FactoryBot.define do
  factory :daily_statistic do
    date { Date.today }
    sequence(:subject) { |n| "Subject #{n}" }
    daily_low { rand(0..50) }
    daily_high { rand(50..100) }
    result_count { rand(1..100) }
  end
end