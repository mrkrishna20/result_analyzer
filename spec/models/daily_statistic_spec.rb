# filepath: spec/models/daily_statistic_spec.rb
require 'rails_helper'

RSpec.describe DailyStatistic, type: :model do
  describe 'validations' do
    describe 'date' do
      context 'when present' do
        it 'is valid' do
          stat = DailyStatistic.new(date: Date.today, subject: 'Mathematics', daily_low: 30, daily_high: 90, result_count: 10)
          expect(stat).to be_valid
        end
      end

      context 'when absent' do
        it 'is invalid' do
          stat = DailyStatistic.new(date: nil, subject: 'Mathematics', daily_low: 30, daily_high: 90, result_count: 10)
          expect(stat).not_to be_valid
          expect(stat.errors[:date]).to include("can't be blank")
        end
      end
    end

    describe 'subject' do
      context 'when present' do
        it 'is valid' do
          stat = DailyStatistic.new(date: Date.today, subject: 'Mathematics', daily_low: 30, daily_high: 90, result_count: 10)
          expect(stat).to be_valid
        end
      end

      context 'when absent' do
        it 'is invalid' do
          stat = DailyStatistic.new(date: Date.today, subject: nil, daily_low: 30, daily_high: 90, result_count: 10)
          expect(stat).not_to be_valid
          expect(stat.errors[:subject]).to include("can't be blank")
        end
      end
    end

    describe 'daily_low' do
      context 'when present and valid' do
        it 'is valid' do
          stat = DailyStatistic.new(date: Date.today, subject: 'Mathematics', daily_low: 30, daily_high: 90, result_count: 10)
          expect(stat).to be_valid
        end
      end

      context 'when absent' do
        it 'is invalid' do
          stat = DailyStatistic.new(date: Date.today, subject: 'Mathematics', daily_low: nil, daily_high: 90, result_count: 10)
          expect(stat).not_to be_valid
          expect(stat.errors[:daily_low]).to include("can't be blank")
        end
      end

      context 'when negative' do
        it 'is invalid' do
          stat = DailyStatistic.new(date: Date.today, subject: 'Mathematics', daily_low: -1, daily_high: 90, result_count: 10)
          expect(stat).not_to be_valid
          expect(stat.errors[:daily_low]).to include('must be greater than or equal to 0')
        end
      end
    end

    describe 'daily_high' do
      context 'when present and valid' do
        it 'is valid' do
          stat = DailyStatistic.new(date: Date.today, subject: 'Mathematics', daily_low: 30, daily_high: 90, result_count: 10)
          expect(stat).to be_valid
        end
      end

      context 'when absent' do
        it 'is invalid' do
          stat = DailyStatistic.new(date: Date.today, subject: 'Mathematics', daily_low: 30, daily_high: nil, result_count: 10)
          expect(stat).not_to be_valid
          expect(stat.errors[:daily_high]).to include("can't be blank")
        end
      end

      context 'when negative' do
        it 'is invalid' do
          stat = DailyStatistic.new(date: Date.today, subject: 'Mathematics', daily_low: 30, daily_high: -1, result_count: 10)
          expect(stat).not_to be_valid
          expect(stat.errors[:daily_high]).to include('must be greater than or equal to 0')
        end
      end
    end

    describe 'result_count' do
      context 'when present and valid' do
        it 'is valid' do
          stat = DailyStatistic.new(date: Date.today, subject: 'Mathematics', daily_low: 30, daily_high: 90, result_count: 10)
          expect(stat).to be_valid
        end
      end

      context 'when absent' do
        it 'is invalid' do
          stat = DailyStatistic.new(date: Date.today, subject: 'Mathematics', daily_low: 30, daily_high: 90, result_count: nil)
          expect(stat).not_to be_valid
          expect(stat.errors[:result_count]).to include("can't be blank")
        end
      end

      context 'when negative' do
        it 'is invalid' do
          stat = DailyStatistic.new(date: Date.today, subject: 'Mathematics', daily_low: 30, daily_high: 90, result_count: -1)
          expect(stat).not_to be_valid
          expect(stat.errors[:result_count]).to include('must be greater than or equal to 0')
        end
      end

      context 'when zero' do
        it 'is valid' do
          stat = DailyStatistic.new(date: Date.today, subject: 'Mathematics', daily_low: 30, daily_high: 90, result_count: 0)
          expect(stat).to be_valid
        end
      end
    end
  end

  describe 'uniqueness' do
    context 'date and subject combination' do
      let!(:existing) { create(:daily_statistic, date: Date.today, subject: 'Mathematics') }

      it 'prevents duplicate date-subject pairs' do
        duplicate = DailyStatistic.new(date: Date.today, subject: 'Mathematics', daily_low: 20, daily_high: 80, result_count: 5)
        expect(duplicate).not_to be_valid
      end

      it 'allows same date with different subjects' do
        new_stat = DailyStatistic.new(date: Date.today, subject: 'Science', daily_low: 20, daily_high: 80, result_count: 5)
        expect(new_stat).to be_valid
      end

      it 'allows same subject on different dates' do
        new_stat = DailyStatistic.new(date: Date.yesterday, subject: 'Mathematics', daily_low: 20, daily_high: 80, result_count: 5)
        expect(new_stat).to be_valid
      end
    end
  end

  describe 'scopes' do
    let!(:today_math) { create(:daily_statistic, date: Date.today, subject: 'Mathematics') }
    let!(:today_science) { create(:daily_statistic, date: Date.today, subject: 'Science') }
    let!(:yesterday_math) { create(:daily_statistic, date: Date.yesterday, subject: 'Mathematics') }

    describe '.for_date' do
      it 'returns statistics for a specific date' do
        results = DailyStatistic.for_date(Date.today)
        expect(results.count).to eq(2)
        expect(results.pluck(:id)).to include(today_math.id, today_science.id)
      end
    end

    describe '.for_subject' do
      it 'returns statistics for a specific subject' do
        results = DailyStatistic.for_subject('Mathematics')
        expect(results.count).to eq(2)
        expect(results.pluck(:id)).to include(today_math.id, yesterday_math.id)
      end
    end
  end

  describe 'edge cases' do
    context 'with daily_low equal to daily_high' do
      it 'is valid' do
        stat = DailyStatistic.new(date: Date.today, subject: 'Mathematics', daily_low: 50, daily_high: 50, result_count: 10)
        expect(stat).to be_valid
      end
    end
  end
end