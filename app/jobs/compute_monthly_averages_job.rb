# filepath: app/jobs/compute_monthly_averages_job.rb
class ComputeMonthlyAveragesJob < ApplicationJob
  queue_as :default

  def perform(month = nil)
    month ||= current_month
    target_date = third_wednesday_monday(month)

    return unless should_run_today?(target_date)

    compute_monthly_averages(month)
  end

  private

  def current_month
    Date.today.strftime("%Y%m").to_i
  end

  def third_wednesday_monday(month)
    # Parse month (YYYYMM format)
    year = month.to_s[0..3].to_i
    month_num = month.to_s[4..5].to_i

    # Find third Wednesday of the month
    first_day = Date.new(year, month_num, 1)
    wday = first_day.wday  # 0 = Sunday, 3 = Wednesday

    # First Wednesday offset
    first_wednesday_offset = (3 - wday + 7) % 7
    third_wednesday = first_day + first_wednesday_offset + 14

    # Return the Monday of that week
    third_wednesday - 3
  end

  def should_run_today?(target_date)
    Date.today == target_date
  end

  def compute_monthly_averages(month)
    year = month.to_s[0..3].to_i
    month_num = month.to_s[4..5].to_i
    start_of_month = Date.new(year, month_num, 1)
    end_of_month = start_of_month.end_of_month

    subjects = DailyStatistic.where(date: start_of_month..end_of_month).distinct.pluck(:subject)

    subjects.each do |subject|
      compute_subject_average(subject, start_of_month, end_of_month)
    end

    Rails.logger.info "Computed monthly averages for #{month} - #{subjects.count} subjects processed"
  end

  def compute_subject_average(subject, start_date, end_date)
    # Get daily statistics ordered by date descending
    daily_stats = DailyStatistic.where(subject: subject)
                                 .where("date >= ? AND date <= ?", start_date, end_date)
                                 .order(date: :desc)

    # Collect stats until we reach at least 200 results
    selected_stats = []
    cumulative_count = 0

    daily_stats.each do |stat|
      selected_stats << stat
      cumulative_count += stat.result_count
      break if cumulative_count >= 200
    end

    return if selected_stats.empty?

    average_high = selected_stats.map(&:daily_high).sum.to_f / selected_stats.size
    average_low = selected_stats.map(&:daily_low).sum.to_f / selected_stats.size

    MonthlyStatistic.find_or_initialize_by(
      month: start_date.strftime("%Y%m").to_i,
      subject: subject
    ).update!(
      average_high: average_high.round,
      average_low: average_low.round,
      result_count: cumulative_count
    )
  end
end