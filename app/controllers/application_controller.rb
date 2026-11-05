class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  helper_method :current_user

  def current_user
    current_credential&.user
  end

  private

    def require_admin
      unless current_credential&.admin?
        redirect_to root_path, alert: "No tienes permisos para acceder a esta página."
      end
    end
end
