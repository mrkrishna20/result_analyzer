# filepath: spec/models/test_result_spec.rb
require 'rails_helper'

RSpec.describe TestResult, type: :model do
  describe 'validations' do
    describe 'student_name' do
      context 'when present' do
        it 'is valid' do
          test_result = TestResult.new(student_name: 'John Doe', subject: 'Mathematics', marks: 85, timestamp: Time.current)
          expect(test_result).to be_valid
        end
      end

      context 'when absent' do
        it 'is invalid' do
          test_result = TestResult.new(student_name: nil, subject: 'Mathematics', marks: 85, timestamp: Time.current)
          expect(test_result).not_to be_valid
          expect(test_result.errors[:student_name]).to include("can't be blank")
        end
      end

      context 'when empty string' do
        it 'is invalid' do
          test_result = TestResult.new(student_name: '', subject: 'Mathematics', marks: 85, timestamp: Time.current)
          expect(test_result).not_to be_valid
        end
      end
    end

    describe 'subject' do
      context 'when present' do
        it 'is valid' do
          test_result = TestResult.new(student_name: 'John Doe', subject: 'Mathematics', marks: 85, timestamp: Time.current)
          expect(test_result).to be_valid
        end
      end

      context 'when absent' do
        it 'is invalid' do
          test_result = TestResult.new(student_name: 'John Doe', subject: nil, marks: 85, timestamp: Time.current)
          expect(test_result).not_to be_valid
          expect(test_result.errors[:subject]).to include("can't be blank")
        end
      end
    end

    describe 'marks' do
      context 'when present and valid' do
        it 'is valid' do
          test_result = TestResult.new(student_name: 'John Doe', subject: 'Mathematics', marks: 85, timestamp: Time.current)
          expect(test_result).to be_valid
        end
      end

      context 'when absent' do
        it 'is invalid' do
          test_result = TestResult.new(student_name: 'John Doe', subject: 'Mathematics', marks: nil, timestamp: Time.current)
          expect(test_result).not_to be_valid
          expect(test_result.errors[:marks]).to include("can't be blank")
        end
      end

      context 'when negative' do
        it 'is invalid' do
          test_result = TestResult.new(student_name: 'John Doe', subject: 'Mathematics', marks: -1, timestamp: Time.current)
          expect(test_result).not_to be_valid
          expect(test_result.errors[:marks]).to include('must be greater than or equal to 0')
        end
      end

      context 'when zero' do
        it 'is valid' do
          test_result = TestResult.new(student_name: 'John Doe', subject: 'Mathematics', marks: 0, timestamp: Time.current)
          expect(test_result).to be_valid
        end
      end
    end

    describe 'timestamp' do
      context 'when present' do
        it 'is valid' do
          test_result = TestResult.new(student_name: 'John Doe', subject: 'Mathematics', marks: 85, timestamp: Time.current)
          expect(test_result).to be_valid
        end
      end

      context 'when absent' do
        it 'is invalid' do
          test_result = TestResult.new(student_name: 'John Doe', subject: 'Mathematics', marks: 85, timestamp: nil)
          expect(test_result).not_to be_valid
          expect(test_result.errors[:timestamp]).to include("can't be blank")
        end
      end
    end
  end

  describe 'edge cases' do
    context 'with zero marks' do
      it 'is valid' do
        test_result = TestResult.new(student_name: 'John Doe', subject: 'Mathematics', marks: 0, timestamp: Time.current)
        expect(test_result).to be_valid
      end
    end

    context 'with negative marks' do
      it 'is invalid' do
        test_result = TestResult.new(student_name: 'John Doe', subject: 'Mathematics', marks: -1, timestamp: Time.current)
        expect(test_result).not_to be_valid
        expect(test_result.errors[:marks]).to include('must be greater than or equal to 0')
      end
    end

    context 'with maximum integer marks' do
      it 'is valid' do
        test_result = TestResult.new(student_name: 'John Doe', subject: 'Mathematics', marks: 2_147_483_647, timestamp: Time.current)
        expect(test_result).to be_valid
      end
    end

    context 'with empty string student_name' do
      it 'is invalid' do
        test_result = TestResult.new(student_name: '', subject: 'Mathematics', marks: 85, timestamp: Time.current)
        expect(test_result).not_to be_valid
      end
    end

    context 'with whitespace only student_name' do
      it 'is invalid' do
        test_result = TestResult.new(student_name: '   ', subject: 'Mathematics', marks: 85, timestamp: Time.current)
        expect(test_result).not_to be_valid
      end
    end
  end
end