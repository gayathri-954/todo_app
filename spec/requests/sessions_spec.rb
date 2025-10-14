require 'rails_helper'

RSpec.describe "User login", type: :request do
  let(:user) { User.create(email: "test@example.com", password: "password123") }

  describe "POST /users/sign_in" do
    it "logs the user in with valid credentials" do
      post user_session_path, params: {
        user: {
          email: user.email,
          password: "password123"
        }
      }

      # Devise redirects after login (302 or 303 depending on Rack version)
      expect(response).to have_http_status(:found).or have_http_status(:see_other)

      follow_redirect!
      expect(response.body).to include("Signed in successfully").or include("Todo") # customize message based on your app
    end

    it "does not log in with invalid credentials" do
      post user_session_path, params: {
        user: {
          email: user.email,
          password: "wrongpassword"
        }
      }

      expect(response).to have_http_status(:unprocessable_entity).or have_http_status(:ok)
      expect(response.body).to include("Invalid Email or password")
    end
  end
end
