# filepath: app/jobs/compute_daily_statistics_job.rb
class ComputeDailyStatisticsJob < ApplicationJob
  queue_as :default

  def perform(date = Date.yesterday)
    subjects = TestResult.where("DATE(timestamp) = ?", date).distinct.pluck(:subject)

    subjects.each do |subject|
      results = TestResult.where("DATE(timestamp) = ?", date).where(subject: subject)

      daily_low = results.minimum(:marks)
      daily_high = results.maximum(:marks)
      result_count = results.count

      DailyStatistic.find_or_initialize_by(date: date, subject: subject).update!(
        daily_low: daily_low,
        daily_high: daily_high,
        result_count: result_count
      )
    end

    Rails.logger.info "Computed daily statistics for #{date} - #{subjects.count} subjects processed"
  end
end