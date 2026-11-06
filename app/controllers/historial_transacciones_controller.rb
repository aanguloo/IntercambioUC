class HistorialTransaccionesController < ApplicationController
  before_action :authenticate_credential!

  def index
    @solicitudes = Request.historial_de(current_user)
  end
end
