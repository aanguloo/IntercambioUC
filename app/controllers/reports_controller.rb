class ReportsController < ApplicationController
  before_action :authenticate_credential!
  before_action :set_reportable

  def new
    @report = Report.new
  end

  def create
    @report = Report.new(report_params)
    @report.reporter = current_user
    @report.reportable = @reportable
    @report.reported_user = @reportable.reported_user
    @report.reported_content =
      if @reportable.is_a?(Message)
        @reportable.mensaje
      elsif @reportable.is_a?(Post)
        @reportable.titulo
      end

    if @report.save
      redirect_back fallback_location: root_path, notice: "Tu reporte fue enviado y será revisado por un administrador"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

    def set_reportable
      @reportable =
        if params[:message_id]
          Message.where(reciever_id: current_user.id).find(params[:message_id])
        elsif params[:post_id]
          Post.find(params[:post_id])
        else
          User.find(params[:user_id])
        end
    end

  def report_params
    params.require(:report).permit(:reason, :description)
  end
end
