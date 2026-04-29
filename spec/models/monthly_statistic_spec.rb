# filepath: spec/models/monthly_statistic_spec.rb
require 'rails_helper'

RSpec.describe MonthlyStatistic, type: :model do
  describe 'validations' do
    describe 'month' do
      context 'when present' do
        it 'is valid' do
          stat = MonthlyStatistic.new(month: 202604, subject: 'Mathematics', average_low: 30, average_high: 90, result_count: 100)
          expect(stat).to be_valid
        end
      end

      context 'when absent' do
        it 'is invalid' do
          stat = MonthlyStatistic.new(month: nil, subject: 'Mathematics', average_low: 30, average_high: 90, result_count: 100)
          expect(stat).not_to be_valid
          expect(stat.errors[:month]).to include("can't be blank")
        end
      end
    end

    describe 'subject' do
      context 'when present' do
        it 'is valid' do
          stat = MonthlyStatistic.new(month: 202604, subject: 'Mathematics', average_low: 30, average_high: 90, result_count: 100)
          expect(stat).to be_valid
        end
      end

      context 'when absent' do
        it 'is invalid' do
          stat = MonthlyStatistic.new(month: 202604, subject: nil, average_low: 30, average_high: 90, result_count: 100)
          expect(stat).not_to be_valid
          expect(stat.errors[:subject]).to include("can't be blank")
        end
      end
    end

    describe 'average_low' do
      context 'when present and valid' do
        it 'is valid' do
          stat = MonthlyStatistic.new(month: 202604, subject: 'Mathematics', average_low: 30, average_high: 90, result_count: 100)
          expect(stat).to be_valid
        end
      end

      context 'when absent' do
        it 'is invalid' do
          stat = MonthlyStatistic.new(month: 202604, subject: 'Mathematics', average_low: nil, average_high: 90, result_count: 100)
          expect(stat).not_to be_valid
          expect(stat.errors[:average_low]).to include("can't be blank")
        end
      end

      context 'when negative' do
        it 'is invalid' do
          stat = MonthlyStatistic.new(month: 202604, subject: 'Mathematics', average_low: -1, average_high: 90, result_count: 100)
          expect(stat).not_to be_valid
          expect(stat.errors[:average_low]).to include('must be greater than or equal to 0')
        end
      end
    end

    describe 'average_high' do
      context 'when present and valid' do
        it 'is valid' do
          stat = MonthlyStatistic.new(month: 202604, subject: 'Mathematics', average_low: 30, average_high: 90, result_count: 100)
          expect(stat).to be_valid
        end
      end

      context 'when absent' do
        it 'is invalid' do
          stat = MonthlyStatistic.new(month: 202604, subject: 'Mathematics', average_low: 30, average_high: nil, result_count: 100)
          expect(stat).not_to be_valid
          expect(stat.errors[:average_high]).to include("can't be blank")
        end
      end

      context 'when negative' do
        it 'is invalid' do
          stat = MonthlyStatistic.new(month: 202604, subject: 'Mathematics', average_low: 30, average_high: -1, result_count: 100)
          expect(stat).not_to be_valid
          expect(stat.errors[:average_high]).to include('must be greater than or equal to 0')
        end
      end
    end

    describe 'result_count' do
      context 'when present and valid' do
        it 'is valid' do
          stat = MonthlyStatistic.new(month: 202604, subject: 'Mathematics', average_low: 30, average_high: 90, result_count: 100)
          expect(stat).to be_valid
        end
      end

      context 'when absent' do
        it 'is invalid' do
          stat = MonthlyStatistic.new(month: 202604, subject: 'Mathematics', average_low: 30, average_high: 90, result_count: nil)
          expect(stat).not_to be_valid
          expect(stat.errors[:result_count]).to include("can't be blank")
        end
      end

      context 'when negative' do
        it 'is invalid' do
          stat = MonthlyStatistic.new(month: 202604, subject: 'Mathematics', average_low: 30, average_high: 90, result_count: -1)
          expect(stat).not_to be_valid
          expect(stat.errors[:result_count]).to include('must be greater than or equal to 0')
        end
      end

      context 'when zero' do
        it 'is valid' do
          stat = MonthlyStatistic.new(month: 202604, subject: 'Mathematics', average_low: 30, average_high: 90, result_count: 0)
          expect(stat).to be_valid
        end
      end
    end
  end

  describe 'uniqueness' do
    context 'month uniqueness' do
      let!(:existing) { create(:monthly_statistic, month: 202604, subject: 'Mathematics') }

      it 'prevents duplicate months' do
        duplicate = MonthlyStatistic.new(month: 202604, subject: 'Science', average_low: 20, average_high: 80, result_count: 50)
        expect(duplicate).not_to be_valid
      end

      it 'allows same subject in different months' do
        new_stat = MonthlyStatistic.new(month: 202603, subject: 'Mathematics', average_low: 20, average_high: 80, result_count: 50)
        expect(new_stat).to be_valid
      end
    end
  end

  describe 'scopes' do
    let!(:current_month) { Date.today.strftime('%Y%m').to_i }
    let!(:math_stat) { create(:monthly_statistic, month: current_month, subject: 'Mathematics') }
    let!(:last_month) { (Date.today - 1.month).strftime('%Y%m').to_i }
    let!(:last_month_math) { create(:monthly_statistic, month: last_month, subject: 'Mathematics') }

    describe '.for_month' do
      it 'returns statistics for a specific month' do
        results = MonthlyStatistic.for_month(current_month)
        expect(results.count).to eq(1)
        expect(results.first.id).to eq(math_stat.id)
      end
    end

    describe '.for_subject' do
      it 'returns statistics for a specific subject' do
        results = MonthlyStatistic.for_subject('Mathematics')
        expect(results.count).to eq(2)
        expect(results.pluck(:id)).to include(math_stat.id, last_month_math.id)
      end
    end
  end

  describe 'edge cases' do
    context 'with average_low equal to average_high' do
      it 'is valid' do
        stat = MonthlyStatistic.new(month: 202604, subject: 'Mathematics', average_low: 50, average_high: 50, result_count: 100)
        expect(stat).to be_valid
      end
    end

    context 'with month at boundary (January)' do
      it 'is valid' do
        stat = MonthlyStatistic.new(month: 202601, subject: 'Mathematics', average_low: 30, average_high: 90, result_count: 100)
        expect(stat).to be_valid
      end
    end

    context 'with month at boundary (December)' do
      it 'is valid' do
        stat = MonthlyStatistic.new(month: 202612, subject: 'Mathematics', average_low: 30, average_high: 90, result_count: 100)
        expect(stat).to be_valid
      end
    end
  end
end