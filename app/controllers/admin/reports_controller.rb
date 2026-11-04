class Admin::ReportsController < ApplicationController
  before_action :authenticate_credential!
  before_action :require_admin!

  def index
    @reports = Report.includes(:reporter, :reported_user).order(created_at: :desc)
    @reports = @reports.where(status: params[:status]) if params[:status].present?
  end

  def show
    @report = Report.find(params[:id])
    Notification.where(report: @report, user: current_user).update_all(read: true)
  end

  def update
    @report = Report.find(params[:id])
    attrs = params.require(:report).permit(:status)
                  .merge(reviewed_by: current_user, reviewed_at: Time.current)

    if @report.update(attrs)
      redirect_to admin_report_path(@report), notice: "Reporte actualizado"
    else
      render :show, status: :unprocessable_entity
    end
  end

  private

    def require_admin!
        redirect_to root_path, alert: "No autorizado" unless current_credential.admin?
    end
    
end