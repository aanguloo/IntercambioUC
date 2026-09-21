class NotificationsController < ApplicationController
    def index
        @notification = Notification.all
        @notifications.unread.update_all(read: true)
    end

    def show
        @notification = Notification.find(params[:id])
    end

    def new
        @notification = Notification.new
    end

    def create
        @notification = Notification.new(notification_params)
        #@notification.id_solicitante = current_user.id (se necesita login y Devise)
        #@notification.id_solicitado = user.id (se necesita login)
        if @notification.save
            redirect_to action: 'show', id: @notification.id
        else
            render :new, status: :unprocessable_entity
        end
    end

    private
    def notification_params
        params.require(:notification).permit(:usuario_solicitado, :solicitud)
    end
end
