# filepath: app/controllers/api/test_results_controller.rb
class Api::TestResultsController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create]

  def create
    @test_result = TestResult.new(test_result_params)

    if @test_result.save
      render json: { success: true, message: "Test result received", data: @test_result }, status: :created
    else
      render json: { success: false, errors: @test_result.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def test_result_params
    params.require(:test_result).permit(:student_name, :subject, :marks, :timestamp)
  end
end