class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  before_action :authenticate_user
  # TODO: Add licenses and comply with library license requirements

  def authenticate_user
    # Default to no access.
    puts "Checking authentication"
    @authenticated = false
    auth = AuthSession.find_by(id: session[:auth_session_id])
    uuid = session[:uuid]
    if auth.present?
      # Browser has a session cookie, is it valid?
      puts "Session found, checking validity"
      if auth.expiry < Time.now
        puts "Session expired"
        # TODO: LOGOUT
      else
        puts "Session valid"
        # Validate uuid to defend against session spoofing
        @authenticated = uuid == auth.uuid
        @privileged = auth.user.privileged
        auth.expiry = Time.now + 1.week
      end
    else
      puts "No session, begin authentication process"
      # No session cookie, begin login process
      # Store the intended page view for redirection after auth
      session[:redirect] = request.path
      redirect_to "/auth_session/new"
    end
  end

  def authenticated?
    @authenticated
  end

  def privileged?
    @privileged
  end

  def session_user
    user = AuthSession.find(session[:auth_session_id]).find_user session[:uuid]
    if user.nil?
      puts "Failed user lookup from session \n#{session}\n#{AuthSession.find_by(id: session[:auth_session_id])}"
    end
    user
  end

  helper_method :authenticated?
  helper_method :privileged?
  helper_method :session_user

  # constant for the valid 3d model extensions.
  THREEDOBJ = [ ".stl", ".obj", ".3mf", ".step" ]

  # This regex will identify valid payment strings
  PAYMENT_REGEX = /\A((\d{4}-\d{5}-((\w{5}-\d{8}-\d)|(\w{5}))-\d{6}(-\d{7})?(-\w{10})?(-\d{10})?(-\w{2})?$)|(\d{6}(\d?){3}))\z/

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes
end
