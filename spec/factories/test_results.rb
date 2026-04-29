# filepath: spec/factories/test_results.rb
FactoryBot.define do
  factory :test_result do
    sequence(:student_name) { |n| "Student #{n}" }
    sequence(:subject) { |n| "Subject #{n}" }
    marks { rand(0..100) }
    timestamp { Time.current }
  end
end