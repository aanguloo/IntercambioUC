class NotificationsController < ApplicationController
    before_action :set_notification, only: [:mark_as_read]
    before_action :authenticate_credential!, only: [:index, :mark_as_read, :show]
    def index
        @notifications = current_user.notifications.recent
    end

    def mark_as_read
        @notification.mark_as_read!
        redirect_back fallback_location: notifications_path
    end

    def show
        @notification = current_user.notifications.find(params[:id])
    end

    private
    def set_notification
        @notification = current_user.notifications.find(params[:id])
    end

end
