class ApplicationController < ActionController::Base
  before_action :authenticate_user!
  
  # Disable CSRF only for JSON (Postman / API testing)
  protect_from_forgery unless: -> { request.format.json? }
end
