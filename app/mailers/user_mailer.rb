class UserMailer < ApplicationMailer
  default from: "alabs@umn.edu"

  def order_confirmation(order, cost)
    @order = order
    @user = order.user
    @cost = cost
    mail(to: @user.email_address, subject: "ALABS Print Request Submitted")
  end
end
