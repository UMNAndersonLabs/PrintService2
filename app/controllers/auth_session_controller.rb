class AuthSessionController < ApplicationController
  # Controls the page view for login
  # Skip authentication because we are already here.
  skip_before_action :authenticate_user

  def new
  end

  def create
    puts "Client requests new session, generating..."
    if (google_account = find_user_or_error)
      # Google user found, create session
      puts "Google account found"
      if (temp_user = User.find_by google_id: google_account.user_id)
        # User already registered
        @user = temp_user
        puts "User already registered, moving to session generation"
      else
        # New user
        puts "New user, init registration"
        @user = User.new name: google_account.name,
                         email_address: google_account.email_address,
                         google_id: google_account.user_id,
                         email_verified: google_account.email_verified?,
                         avatar_url: google_account.avatar_url,
                         locale: google_account.locale,
                         given_name: google_account.given_name,
                         family_name: google_account.family_name
        puts "User validity: #{@user.valid?}"
        @user.save
      end
      auth_session = AuthSession.new user: @user,
                                     expiry: Time.now + 1.week,
                                     uuid: "NULL"
      auth_session.save
      puts "Auth session validity: #{auth_session.valid?}"
      session[:auth_session_id] = auth_session.id
      session[:uuid] = auth_session.uuid
      redirect_to session[:redirect]
      return
    end
    # Oauth Error.
    puts "Oauth error!"
  end

  def auth_session
  end

  private

  def find_user_or_error
    if (id_token = flash[:google_sign_in]["id_token"])
      GoogleSignIn::Identity.new(id_token)
    elsif (error = flash[:google_sign_in][:error])
      logger.error "Google authentication error: #{error}"
      nil
    end
  end
end
