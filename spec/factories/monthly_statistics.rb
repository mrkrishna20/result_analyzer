# filepath: spec/factories/monthly_statistics.rb
FactoryBot.define do
  factory :monthly_statistic do
    month { Date.today.strftime('%Y%m').to_i }
    sequence(:subject) { |n| "Subject #{n}" }
    average_low { rand(0..50) }
    average_high { rand(50..100) }
    result_count { rand(100..1000) }
  end
end