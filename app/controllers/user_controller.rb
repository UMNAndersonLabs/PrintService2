class UserController < SecurePageController
  def index
    @users = User.all
  end

  def show
    @user = find_user
  end

  def update
    user = find_user
    user.update(user_params)
    user.save
  end

  def find_user
    User.find_by(id: params[:id])
  end

  def user_params
    params.expect(user: [ :privileged ])
  end
end
