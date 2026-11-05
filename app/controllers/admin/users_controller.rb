class Admin::UsersController < Admin::BaseController
  def low_rated
    @users = User.low_average_rating.no_suspendidos.order(:average_rating)
  end

  def suspended
    @users = User.where(status: "suspendido").order(updated_at: :desc)
  end

  def suspend
    @user = User.find(params[:id])
    if @user.suspend!
      redirect_to admin_root_path, notice: "Usuario suspendido exitosamente."
    else
      redirect_to admin_root_path, alert: "No se pudo suspender al usuario."
    end
  end

  def unsuspend
    @user = User.find(params[:id])
    if @user.unsuspend!
      redirect_to admin_suspended_path, notice: "Usuario reactivado. Sus publicaciones anteriores no se recuperan."
    else
      redirect_to admin_suspended_path, alert: "No se pudo reactivar al usuario."
    end
  end
end
