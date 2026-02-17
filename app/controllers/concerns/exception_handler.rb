module ExceptionHandler
  extend ActiveSupport::Concern

  class AuthenticationError < StandardError; end
  class MissingToken < StandardError; end
  class InvalidToken < StandardError; end

  included do
    #επιστρέφει 422
    rescue_from ActiveRecord::RecordInvalid, with: :four_twenty_two
    rescue_from ExceptionHandler::AuthenticationError, with: :unauthorized_request
    rescue_from ExceptionHandler::MissingToken, with: :four_twenty_two
    rescue_from ExceptionHandler::InvalidToken, with: :four_twenty_two

    #επιστρέφει 404
    rescue_from ActiveRecord::RecordNotFound do |e|
      render json: { message: e.message }, status: :not_found
    end
  end

  private

  #επιστρέφει 422
  def four_twenty_two(e)
    render json: { message: e.message }, status: :unprocessable_entity
  end

  #επιστρέφει 401
  def unauthorized_request(e)
    render json: { message: e.message }, status: :unauthorized
  end
end