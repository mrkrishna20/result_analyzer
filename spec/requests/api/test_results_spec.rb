# filepath: spec/requests/api/test_results_spec.rb
require 'rails_helper'

RSpec.describe Api::TestResultsController, type: :request do
  describe 'POST /api/test_results' do
    context 'with valid parameters' do
      let(:valid_params) do
        {
          test_result: {
            student_name: 'John Doe',
            subject: 'Mathematics',
            marks: 85,
            timestamp: '2026-04-29T10:00:00Z'
          }
        }
      end

      it 'creates a new test result' do
        expect {
          post '/api/test_results', params: valid_params, as: :json
        }.to change(TestResult, :count).by(1)
      end

      it 'returns a success response' do
        post '/api/test_results', params: valid_params, as: :json

        expect(response).to have_http_status(:created)
        json_response = JSON.parse(response.body)
        expect(json_response['success']).to be true
        expect(json_response['message']).to eq('Test result received')
      end

      it 'returns the created test result data' do
        post '/api/test_results', params: valid_params, as: :json

        json_response = JSON.parse(response.body)
        expect(json_response['data']['student_name']).to eq('John Doe')
        expect(json_response['data']['subject']).to eq('Mathematics')
        expect(json_response['data']['marks']).to eq(85)
      end
    end

    context 'with invalid parameters' do
      context 'when student_name is missing' do
        let(:invalid_params) do
          {
            test_result: {
              subject: 'Mathematics',
              marks: 85,
              timestamp: '2026-04-29T10:00:00Z'
            }
          }
        end

        it 'does not create a new test result' do
          expect {
            post '/api/test_results', params: invalid_params, as: :json
          }.not_to change(TestResult, :count)
        end

        it 'returns an unprocessable entity status' do
          post '/api/test_results', params: invalid_params, as: :json

          expect(response).to have_http_status(:unprocessable_entity)
        end

        it 'returns an error response' do
          post '/api/test_results', params: invalid_params, as: :json

          json_response = JSON.parse(response.body)
          expect(json_response['success']).to be false
          expect(json_response['errors']).to include("Student name can't be blank")
        end
      end

      context 'when subject is missing' do
        let(:invalid_params) do
          {
            test_result: {
              student_name: 'John Doe',
              marks: 85,
              timestamp: '2026-04-29T10:00:00Z'
            }
          }
        end

        it 'does not create a new test result' do
          expect {
            post '/api/test_results', params: invalid_params, as: :json
          }.not_to change(TestResult, :count)
        end

        it 'returns an error response' do
          post '/api/test_results', params: invalid_params, as: :json

          json_response = JSON.parse(response.body)
          expect(json_response['success']).to be false
          expect(json_response['errors']).to include("Subject can't be blank")
        end
      end

      context 'when marks is missing' do
        let(:invalid_params) do
          {
            test_result: {
              student_name: 'John Doe',
              subject: 'Mathematics',
              timestamp: '2026-04-29T10:00:00Z'
            }
          }
        end

        it 'does not create a new test result' do
          expect {
            post '/api/test_results', params: invalid_params, as: :json
          }.not_to change(TestResult, :count)
        end

        it 'returns an error response' do
          post '/api/test_results', params: invalid_params, as: :json

          json_response = JSON.parse(response.body)
          expect(json_response['success']).to be false
          expect(json_response['errors']).to include("Marks can't be blank")
        end
      end

      context 'when marks is negative' do
        let(:invalid_params) do
          {
            test_result: {
              student_name: 'John Doe',
              subject: 'Mathematics',
              marks: -5,
              timestamp: '2026-04-29T10:00:00Z'
            }
          }
        end

        it 'does not create a new test result' do
          expect {
            post '/api/test_results', params: invalid_params, as: :json
          }.not_to change(TestResult, :count)
        end

        it 'returns an error response' do
          post '/api/test_results', params: invalid_params, as: :json

          json_response = JSON.parse(response.body)
          expect(json_response['success']).to be false
          expect(json_response['errors']).to include('Marks must be greater than or equal to 0')
        end
      end
    end

    context 'with missing test_result wrapper' do
      let(:invalid_params) do
        {
          student_name: 'John Doe',
          subject: 'Mathematics',
          marks: 85
        }
      end

      it 'returns an unprocessable entity status' do
        post '/api/test_results', params: invalid_params, as: :json

        expect(response).to have_http_status(:unprocessable_entity)
      end
    end

    context 'with empty parameters' do
      let(:empty_params) do
        {
          test_result: {}
        }
      end

      it 'does not create a new test result' do
        expect {
          post '/api/test_results', params: empty_params, as: :json
        }.not_to change(TestResult, :count)
      end

      it 'returns a bad request status' do
        post '/api/test_results', params: empty_params, as: :json

        expect(response).to have_http_status(:bad_request)
      end
    end
  end
end