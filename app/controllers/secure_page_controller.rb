# This controller manages the security for any employee-only pages
# Whenever a controller should not be publicly accessible by
# users, it should inherit from this controller.

class SecurePageController < ApplicationController
  before_action :ensure_privileged

  def ensure_privileged
    puts "Secure page requested, checking permissions..."
    @authenticated &= privileged?
    puts "@privileged = #{privileged?}"
    unless @authenticated
      head 403
    end
  end
end
