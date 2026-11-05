class Admin::UsersController < Admin::BaseController
  def low_rated
    @users = User.low_average_rating.order(:average_rating)
  end

  def suspend
    @user = User.find(params[:id])
    if @user.suspend!
      redirect_to admin_root_path, notice: "Usuario suspendido exitosamente."
    else
      redirect_to admin_root_path, alert: "No se pudo suspender al usuario."
    end
  end
end